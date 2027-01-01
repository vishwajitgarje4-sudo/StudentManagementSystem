
package com.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import com.entity.StudentEntity;

import jakarta.mail.internet.MimeMessage;

@Service
public class EmailService {

    @Autowired
    private JavaMailSender javaMailSender;

    public void sendRegistrationMail(StudentEntity entity) {

        try {

            MimeMessage mimeMessage =
                    javaMailSender.createMimeMessage();

            MimeMessageHelper helper =
                    new MimeMessageHelper(mimeMessage, true, "UTF-8");

            helper.setTo(entity.getEmail());

            helper.setSubject(
                "Registration Confirmed | Welcome to Student Portal"
            );

            String emailContent = """
                <!DOCTYPE html>
                <html>
                <body style="margin:0;padding:0;
                    background-color:#f1f5f9;
                    font-family:Arial,Helvetica,sans-serif;">

                <table width="100%" cellpadding="0" cellspacing="0"
                    border="0" style="background:#f1f5f9;padding:30px 10px;">

                  <tr>
                    <td align="center">

                      <table width="600" cellpadding="0"
                        cellspacing="0" border="0"
                        style="max-width:600px;width:100%;
                        background:#ffffff;border-radius:12px;
                        overflow:hidden;">

                        <tr>
                          <td align="center"
                            style="background-color:#111c3a;
                            padding:35px 25px;color:#ffffff;">

                            <div style="font-size:25px;
                                font-weight:bold;letter-spacing:2px;">
                                &#127891; STUDENT PORTAL
                            </div>

                            <div style="margin-top:30px;
                                font-size:42px;color:#34d399;">
                                &#10004;
                            </div>

                            <h1 style="font-size:27px;
                                margin:12px 0;color:#ffffff;">
                                You're officially registered!
                            </h1>

                            <p style="font-size:14px;
                                color:#cbd5e1;margin:0;">
                                Welcome aboard. Your journey starts here.
                            </p>

                          </td>
                        </tr>

                        <tr>
                          <td style="padding:35px 30px;">

                            <h2 style="color:#172554;
                                font-size:23px;margin:0 0 15px;">
                                Hello {{NAME}}! &#128075;
                            </h2>

                            <p style="font-size:15px;
                                line-height:1.8;color:#475569;">
                                Congratulations! Your student registration
                                has been completed successfully.
                                We're excited to have you as part of
                                our community.
                            </p>

                            <table width="100%" cellpadding="0"
                                cellspacing="0" border="0"
                                style="background:#f1f5ff;
                                border:1px solid #dce4f2;
                                border-radius:10px;margin-top:25px;">

                              <tr>
                                <td style="padding:20px;">

                                  <h3 style="color:#172554;
                                    margin:0 0 18px;font-size:17px;">
                                    YOUR REGISTRATION DETAILS
                                  </h3>

                                  <p style="font-size:14px;
                                    color:#64748b;margin:12px 0 4px;">
                                    STUDENT NAME
                                  </p>

                                  <p style="font-size:15px;
                                    color:#172554;font-weight:bold;margin:0;">
                                    {{NAME}}
                                  </p>

                                  <hr style="border:0;
                                    border-top:1px solid #dce4f2;
                                    margin:14px 0;">

                                  <p style="font-size:14px;
                                    color:#64748b;margin:0 0 4px;">
                                    STUDENT ID
                                  </p>

                                  <p style="font-size:15px;
                                    color:#172554;font-weight:bold;margin:0;">
                                    {{ID}}
                                  </p>

                                  <hr style="border:0;
                                    border-top:1px solid #dce4f2;
                                    margin:14px 0;">

                                  <p style="font-size:14px;
                                    color:#64748b;margin:0 0 4px;">
                                    EMAIL ADDRESS
                                  </p>

                                  <p style="font-size:15px;
                                    color:#172554;font-weight:bold;margin:0;">
                                    {{EMAIL}}
                                  </p>

                                </td>
                              </tr>

                            </table>

                            <table width="100%" cellpadding="0"
                                cellspacing="0" border="0"
                                style="background:#ecfdf5;
                                border-radius:8px;margin-top:22px;">

                              <tr>
                                <td style="padding:17px;">

                                  <p style="color:#047857;
                                    font-size:15px;font-weight:bold;
                                    margin:0 0 6px;">
                                    &#10004; Registration Confirmed
                                  </p>

                                  <p style="color:#047857;
                                    font-size:13px;line-height:1.6;
                                    margin:0;">
                                    Your details have been successfully
                                    recorded in our system.
                                  </p>

                                </td>
                              </tr>

                            </table>

                            <h3 style="color:#172554;
                                font-size:18px;margin-top:28px;">
                                What's next?
                            </h3>

                            <p style="font-size:14px;
                                color:#475569;line-height:1.8;">
                                You can now enjoy the services available
                                through our student management portal.
                                We look forward to being part of your journey!
                            </p>

                            <p style="font-size:14px;
                                color:#475569;line-height:1.8;
                                margin-top:25px;">
                                Warm regards,<br>
                                <strong style="color:#172554;">
                                    Student Portal Team
                                </strong>
                            </p>

                          </td>
                        </tr>

                        <tr>
                          <td align="center"
                            style="background:#111c3a;padding:25px 20px;">

                            <h3 style="color:#ffffff;
                                margin:0 0 10px;font-size:18px;">
                                STUDENT PORTAL
                            </h3>

                            <p style="font-size:12px;
                                color:#cbd5e1;line-height:1.7;
                                margin:0;">
                                Making student management simpler and smarter.
                            </p>

                            <hr style="border:0;
                                border-top:1px solid #34415f;
                                margin:18px 0;">

                            <p style="font-size:11px;
                                color:#94a3b8;margin:0;line-height:1.7;">
                                This is an automated email.
                                Please do not reply to this message.
                                <br>
                                &copy; 2026 Student Portal.
                                All rights reserved.
                            </p>

                          </td>
                        </tr>

                      </table>

                    </td>
                  </tr>

                </table>

                </body>
                </html>
                """;

            // Replace dynamic student details
            emailContent = emailContent
                    .replace("{{NAME}}", entity.getName())
                    .replace("{{ID}}", String.valueOf(entity.getId()))
                    .replace("{{EMAIL}}", entity.getEmail());

            helper.setText(emailContent, true);

            javaMailSender.send(mimeMessage);

        } catch (Exception e) {

            throw new RuntimeException(
                "Failed to send registration email", e
            );
        }
    }
}
