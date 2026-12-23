Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039394;
	b=AcFVgLicjJJDxfwGn3aaqdqBgG5CoR6/NYvVr/YGcAVryAKzraUW7hoyBAGSEFDpl+uH
	 /6esK/9Oz3rJOJjm3B5+/di4c+X4VzbitmkXwr5SIqgwbwHzHx7HakUymxyYdSKGN65wh
	 z8wYXj73JqoIUy5Ccs5uUkZyXPYCXKeASV/oVSrnURsx6dkozIFEPdG3Y/Ohsw0s+tji7
	 dR5b7VjE9Ev0Dcq2Nwwg7NgULGwetKkWXq2S9xlQd5pjPpwfFNoTTXl4srVCNPxWp7nW1
	 bDNDM1dmE0pCDjyeUK8rrgq5kp44JmFBIeDCUDFRemMsVa86xBwon3qVq0ixToYXItQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ft+IM94UIjbIwFYldu5UNVoGtUVpGC93e1zKqSurloU=;
	b=yQIXQTQu6aKbxejf9F05G54Y3VTzwSsv3e5OXS99AR+TQyVqQDhHfuwRKoGLHNJqpaR+
	 sEiP6j1zZbPMJF13WUMeBYSvt0cfq98abzzE68CTm1tB7NSTvMHjrmzwirOa90c7TWbrp
	 YMEvtG+npkiR9AmQPQZOlijyq3G1dTqMzdaJc8cS2m8ulIvCjOmjwQO/JKDbMYQtX/ST5
	 KNVBeTe3rHIq1EAPEjTcbqPuTf5Aygf10cR7CAZrbe5CjFChKt+DRIuB4r0Ndu26huWqm
	 Zxzb0eOP1E/OD7pruyUHEOHE2QxD23/nec+pro5hjcvuSC0RvAyvUKokcVdM/2ddPIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ5rEk6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB2A606A31A;
	Wed, 23 Dec 2026 15:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ5rEk6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA051F000DC;
	Wed, 23 Dec 2026 15:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039394;
	bh=Ft+IM94UIjbIwFYldu5UNVoGtUVpGC93e1zKqSurloU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WJ5rEk6db/7BKSzaXriAfJKD6z5pIQspyD1Vh3TTp1ZNTRZhXsFxe0Sy3zoHgG4n6
	 5sCD+aQSbBfowB23L9T+wGPv0Cog2M99IN3+7gh7pA3tlGo8tNWJOJOrohWxtoR/Os
	 yfvdfgmBNtv4UiQGELqBSDiaH0JzLLKGMuUdsxHjFuCxKmXF4OmsSzonI+V4lFXNP0
	 Oi71HwH6NKnyMnYVoAyuW/v2Uv32UTCebrJu18hK/cgU1nby6xfZOEp21chTy89VHS
	 5T5S5NL3AEdlQrR1Nw8QrQlk2QLCdt6mgvMkdv/jpc5wVx7T1SUYrCh/EmMvwOZnTi
	 aooNJMu0S+a3Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Elliot Tester <elliotctester@gmail.com>,
	Marko Friedemann <mfr@bmx-chemnitz.de>,
	Oliver Schwartz <Oliver.Schwartz@gmx.de>,
	Steven Toth <steve@toth.demon.co.uk>,
	Franz Lehner <franz@caos.at>,
	Ivan Hawkes <blackhawk@ivanhawkes.com>,
	Dominic Cerquetti <binary1230@yahoo.com>,
	Adam Buchbinder <adam.buchbinder@gmail.com>,
	Jan Kratochvil <honza@jikos.cz>,
	Christoph Fritz <chf.fritz@googlemail.com>,
	Pavel Rojtberg <rojtberg@gmail.com>,
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/5] Input: xpad - flush presence work on xpad360w_start_input() failure
Date: Wed, 23 Dec 2026 15:22:28 +0000
Message-ID: <20261223152259.2165114-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223152259.2165114-1-lee@kernel.org>
References: <20261223152259.2165114-1-lee@kernel.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

xpad360w_start_input() submits xpad->irq_in before sending the presence
inquiry.  If an incoming packet updates xpad->pad_present and schedules
xpad->work before xpad_inquiry_pad_presence() fails, the error path
kills the URB without waiting for xpad->work, allowing
xpad_presence_work() to run after xpad_probe() frees xpad or leaving
any input device registered by the worker torn down improperly.

Flush xpad->work synchronously after killing xpad->irq_in on error so
xpad->pad_present stays synchronised with xpad->input_created during
xpad_resume() failures (matching xpad360w_stop_input()), and run
xpad_deinit_input() and xpad_stop_output() on probe failure in case
xpad_presence_work() created the input device.

Fixes: 09c8b00ae3e1 ("Input: xpad - handle "present" and "gone" correctly")
Closes: https://sashiko.dev/#/bug/linux-0c0def42-a340-45bb-860d-c99ba757f43b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Use flush_work() instead of cancel_work_sync() on
   xpad360w_start_input() failure

 drivers/input/joystick/xpad.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5224e8..13a584893c5e 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -1881,6 +1881,7 @@ static int xpad360w_start_input(struct usb_xpad *xpad)
 	error = xpad_inquiry_pad_presence(xpad);
 	if (error) {
 		usb_kill_urb(xpad->irq_in);
+		flush_work(&xpad->work);
 		return error;
 	}
 
@@ -2211,8 +2212,11 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 		 * we're waiting for.
 		 */
 		error = xpad360w_start_input(xpad);
-		if (error)
+		if (error) {
+			xpad_deinit_input(xpad);
+			xpad_stop_output(xpad);
 			goto err_deinit_output;
+		}
 		/*
 		 * Wireless controllers require RESET_RESUME to work properly
 		 * after suspend. Ideally this quirk should be in usb core
-- 
2.98.0.rc2.307.g244b56dba8-goog

