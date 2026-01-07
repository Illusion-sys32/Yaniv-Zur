document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('orderForm');
    const submitButton = form.querySelector('button[type="submit"]');
    
    // Input elements
    const nameInput = document.getElementById('name');
    const emailInput = document.getElementById('email');
    const dateInput = document.getElementById('date');
    const timeInput = document.getElementById('time');
    const notesTextarea = document.getElementById('notes');
    
    // Character counter for notes
    notesTextarea.addEventListener('input', () => {
        const counter = notesTextarea.parentElement.querySelector('.char-counter');
        counter.textContent = `${notesTextarea.value.length} / 500`;
    });

    // Helper function to pad numbers with leading zeros
    function padNumber(num) {
        return num.toString().padStart(2, '0');
    }

    // Helper function to show error
    function showError(input, message) {
        const formGroup = input.closest('.form-group');
        formGroup.classList.remove('success');
        formGroup.classList.add('error');
        const errorElement = formGroup.querySelector('.error-message');
        if (errorElement) errorElement.textContent = message;
    }

    // Helper function to show success
    function showSuccess(input) {
        const formGroup = input.closest('.form-group');
        formGroup.classList.remove('error');
        formGroup.classList.add('success');
    }

    // Helper function to check if year is leap year
    function isLeapYear(year) {
        return (year % 4 === 0 && year % 100 !== 0) || (year % 400 === 0);
    }

    // Helper function to get days in month
    function getDaysInMonth(month, year) {
        const daysInMonth = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
        if (month === 2 && isLeapYear(year)) {
            return 29;
        }
        return daysInMonth[month - 1];
    }

    // Helper function to check if date is valid
    function isValidDate(day, month, year) {
        if (month < 1 || month > 12) return false;
        
        const daysInMonth = getDaysInMonth(month, year);
        if (day < 1 || day > daysInMonth) return false;
        
        const date = new Date(year, month - 1, day);
        return date.getFullYear() === year &&
               date.getMonth() === month - 1 &&
               date.getDate() === day;
    }

    // Helper function to format date parts
    function formatDatePart(value, isMonth = false) {
        value = parseInt(value);
        if (isMonth) {
            if (value > 12) value = 12;
            if (value < 1) value = 1;
        }
        return value.toString().padStart(2, '0');
    }

    // Validation functions
    const validators = {
        name: (value) => {
            const hebrewPattern = /^[\u0590-\u05FF\s]{2,}$/;
            if (!value) return 'שם הוא שדה חובה';
            if (!hebrewPattern.test(value)) return 'נא להזין שם בעברית בלבד';
            return '';
        },
        
        email: (value) => {
            const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!value) return 'אימייל הוא שדה חובה';
            if (!emailPattern.test(value)) return 'נא להזין כתובת אימייל תקינה';
            return '';
        }
    };

    function validateDate(dateStr) {
        const [day, month, year] = dateStr.split('.').map(Number);
        const currentDate = new Date();
        const selectedDate = new Date(2000 + year, month - 1, day);
        
        if (selectedDate < currentDate) return 'לא ניתן לבחור תאריך שעבר';
        if (!isValidDate(day, month, 2000 + year)) return 'תאריך לא תקין';
        return '';
    }

    function validateTime(timeStr) {
        const [hours, minutes] = timeStr.split(':').map(Number);
        if (hours < 9 || hours > 17) return 'שעות פעילות: 9:00-17:00';
        if (minutes % 15 !== 0) return 'יש לבחור זמנים במרווחים של 15 דקות';
        return '';
    }

    // Date formatting and validation
    let dateInputTimeout;
    dateInput.addEventListener('input', (e) => {
        let value = e.target.value.replace(/\D/g, ''); // Remove non-digits
        
        // Handle initial formatting
        if (value.length >= 2) {
            const day = parseInt(value.substring(0, 2));
            if (day > 31) value = '31' + value.substring(2);
            if (day === 0) value = '01' + value.substring(2);
        }
        
        // Handle month formatting with single digit
        if (value.length >= 3) {
            const month = value.substring(2, value.length > 3 ? 4 : 3);
            const monthNum = parseInt(month);
            if (monthNum > 12) {
                value = value.substring(0, 2) + formatDatePart(month, true) + value.substring(4);
            }
        }

        // Format as DD.MM or DD.MM.YY
        if (value.length >= 2) {
            value = value.substring(0, 2) + (value.length > 2 ? '.' : '') + value.substring(2);
            if (value.length >= 5) {
                value = value.substring(0, 5) + (value.length > 5 ? '.' : '') + value.substring(5);
            }
        }
        
        e.target.value = value;

        // Clear any existing timeout
        clearTimeout(dateInputTimeout);

        // Set new timeout for auto-completion
        dateInputTimeout = setTimeout(() => {
            // If we have DD.MM format, add current year
            if (value.length === 5) {
                const currentYear = new Date().getFullYear().toString().slice(-2);
                value += '.' + currentYear;
                e.target.value = value;
            }

            // Format month if needed (e.g., 22.5 -> 22.05)
            if (value.includes('.')) {
                const parts = value.split('.');
                if (parts[1] && parts[1].length === 1) {
                    parts[1] = formatDatePart(parts[1], true);
                    value = parts.join('.');
                    e.target.value = value;
                }
            }

            // Validate final date
            if (value.length === 8) {
                const [day, month, year] = value.split('.').map(Number);
                const fullYear = 2000 + year;
                
                if (!isValidDate(day, month, fullYear)) {
                    const daysInMonth = getDaysInMonth(month, fullYear);
                    showError(dateInput, `חודש ${month} יכול להכיל עד ${daysInMonth} ימים${month === 2 ? ' (29 בשנה מעוברת)' : ''}`);
                } else {
                    showSuccess(dateInput);
                }
            }
        }, 1000); // Wait 1 second after user stops typing
    });

    // Time formatting and validation
    timeInput.addEventListener('input', (e) => {
        let value = e.target.value.replace(/\D/g, ''); // Remove non-digits
        
        if (value.length >= 2) {
            const hours = parseInt(value.substring(0, 2));
            if (hours > 17) value = '17' + value.substring(2); // Max 17:00
            if (hours < 9) value = '09' + value.substring(2);  // Min 09:00
            if (hours === 0) value = '09' + value.substring(2);
        }
        
        if (value.length >= 4) {
            // Force minutes to be exact 15-minute intervals
            const minutes = parseInt(value.substring(2));
            let roundedMinutes = Math.floor(minutes / 15) * 15;
            if (roundedMinutes >= 60) roundedMinutes = 45;
            value = value.substring(0, 2) + padNumber(roundedMinutes);
        }

        // Format as HH:MM
        if (value.length >= 2) {
            value = value.substring(0, 2) + (value.length > 2 ? ':' : '') + value.substring(2);
        }
        
        e.target.value = value;
        
        // Validate time
        if (value.length === 5) {
            const [hours, minutes] = value.split(':').map(Number);
            if (minutes % 15 !== 0) {
                showError(timeInput, 'זמנים אפשריים: 00, 15, 30, 45 דקות בלבד');
            } else if (hours < 9 || hours > 17) {
                showError(timeInput, 'שעות פעילות: 9:00-17:00');
            } else {
                showSuccess(timeInput);
            }
        }
    });

    // Real-time validation for name and email
    nameInput.addEventListener('input', () => {
        const error = validators.name(nameInput.value);
        if (error) {
            showError(nameInput, error);
        } else {
            showSuccess(nameInput);
        }
    });

    emailInput.addEventListener('input', () => {
        const error = validators.email(emailInput.value);
        if (error) {
            showError(emailInput, error);
        } else {
            showSuccess(emailInput);
        }
    });

    // Form submission
    form.addEventListener('submit', async (e) => {
        e.preventDefault();
        
        // Validate all fields
        const nameError = validators.name(nameInput.value);
        const emailError = validators.email(emailInput.value);
        const dateError = dateInput.value ? validateDate(dateInput.value) : 'תאריך הוא שדה חובה';
        const timeError = timeInput.value ? validateTime(timeInput.value) : 'שעה היא שדה חובה';

        if (nameError) showError(nameInput, nameError);
        if (emailError) showError(emailInput, emailError);
        if (dateError) showError(dateInput, dateError);
        if (timeError) showError(timeInput, timeError);

        if (nameError || emailError || dateError || timeError) {
            return;
        }

        // Show loading state
        form.classList.add('loading');
        submitButton.disabled = true;

        try {
            // Simulate API call - replace with your actual submission logic
            await new Promise(resolve => setTimeout(resolve, 1500));
            
            // Success - you would typically submit to a server here
            alert('ההזמנה נשלחה בהצלחה!');
            form.reset();
            
            // Reset success/error states
            form.querySelectorAll('.form-group').forEach(group => {
                group.classList.remove('success', 'error');
            });
            
        } catch (error) {
            alert('אירעה שגיאה בשליחת הטופס. נא לנסות שוב.');
        } finally {
            form.classList.remove('loading');
            submitButton.disabled = false;
        }
    });


});