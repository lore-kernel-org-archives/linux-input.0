Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198300;
	b=gKp0GQWY/8/8TFGSBJ9mpRtISNCjZeeDWflG/aXUiZXoQatLASOQUzOEA7iDDlkrxbOS
	 yK+fzw5scMIfbiGkY1XlTCJskzsfEY242GaIr1qFvyfGPfBaLhkpYOGlmr9v0cRH77l+5
	 5nxPwJTUE0LWAskrOaec8oD1MP5+SfEt9zyuvvueR22OVSH0LAI0kJCHQdrU7YYLIvVKs
	 UaKydkH+QdWE7iF49bSyGSdXmm0xtCQqPtnCl8/1Zu7K4epZqz3ZzzMkaVex+6nlis26P
	 SrEMOgYnXB6IxH+7XVg8fHJALl88eHsTUTtR2jaMSH4502XmGSbK2rGCq6ktLye1WVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198300;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jCpp347zrnAWpD0nPfgzagQQcpzaOlOg7DIxa3FUaS4=;
	b=cXyKZj8d+A7u+S/eLsIbuQTHR23MXAyOPFr1DG+Erl5VCYQIhO6rrgpshiGLqMO4rDCs
	 R6qhdqrpK5MGxImtoCAmCcnKtrkNNvilSsXaCvjdKA+qCPAed64UYuxo8LLwt6z9KI3Iw
	 Ofu8yCyqappXUHtYg/vlMCvPw2ttonJ+b+K6vDceS/1nOxaDJnGqHkoitxA5rRFY2veoZ
	 5Nr2D5jx6VZeAAicdkQq2YTrF/rXL3HB8XHbsi3HdbGyeXTXn1iaqfOOt7O+mrDblNVp2
	 WdS5WdQHx4aIQm7WrzPpSUlfLka8kNTso7O7G6zAhcO4WaJ/a58QiXy8unpBVEj9XFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LowvrSY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1103D606A32C
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LowvrSY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838FB1F00936;
	Sun, 13 Dec 2026 21:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198299;
	bh=jCpp347zrnAWpD0nPfgzagQQcpzaOlOg7DIxa3FUaS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LowvrSY67V6eG56ttMEhN+I4bPsvhf8vcu4RPVGqfEe901Lc3k7/gHXkJ3Mvig5jk
	 rTyj9f15Fyjt6F9vua5NPDcQtR02CCRTeDulBkb9yVzOpYnEWy7Gji50LlxPZ6ddBG
	 J24gLgNej9YqytvxmiAFmqe3c7/JhmdpXEojcqcIdC3d2yIjoap/WMstNcq0OvlmqL
	 rYt8x0qt7Is0GD5GshqpmtMD5OyCDzTDFqE0V345yLlA8Fxx+pkTChYqtdtuijeTED
	 jtZ7xBG0I2zYhL6VEHuFRcAjgZp/UBwmufLwb08QYdz1ryZgGrD0h7VOXxhGE2c9XT
	 EjO542Y6oRxkw==
Message-ID: <sashiko-outbox-267315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 13/20] HID: asus: add support for turbo buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-14-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-14-denis.benato@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:44:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: runtime PM self-deadlock on reset-resume via
  hid_hw_power()
--

commit ec39dd3969a70826e6cae9a35594bd8b20635482
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for turbo buttons

This commit adds sysfs attributes and restore support for ROG Ally
per-button turbo and toggle periods.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 7f1fb684009e7..1b013562aff09 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -2685,6 +3043,12 @@ static int hid_asus_ally_init(struct hid_device *h=
dev)
>  			if (ret < 0)
>  				hid_warn(hdev, "Failed to restore gamepad mode: %d\n", ret);
>  		}
> +
> +		if (ally_prefs.initialized && ally_prefs.turbo_support) {
> +			ret =3D ally_set_turbo_params(hdev);
> +			if (ret < 0)
> +				hid_warn(hdev, "Failed to restore turbo parameters: %d\n", ret);
> +		}
>  	}
> =20
>  	hid_hw_power(hdev, PM_HINT_NORMAL);

[Severity: High]
Can calling ally_set_turbo_params() from hid_asus_ally_init() deadlock
runtime PM on reset-resume?

When the ROG Ally interface is autosuspended and a runtime resume takes
the reset-resume path (for example, on a write to turbo_period),
ally_set_turbo_params() reaches hid_hw_power(hdev, PM_HINT_FULLON) via
ally_gamepad_send_packet() -> asus_kbd_set_report():

ally_btn_period_store()
  hid_hw_power(hdev, PM_HINT_FULLON)
    rpm_resume(&intf->dev, RPM_GET_PUT)
      rpm_resume(&udev->dev, 0)         /* sets udev RPM_RESUMING */
        usb_runtime_resume()
          ...
            hid_asus_ally_reset_resume()
              hid_asus_ally_init()
                ally_set_turbo_params()
                  asus_kbd_set_report()
                    hid_hw_power(hdev, PM_HINT_FULLON)
                      rpm_resume(&intf->dev, RPM_GET_PUT)
                        rpm_resume(&udev->dev, 0)  <-- deadlocks

Because intf->dev is still RPM_SUSPENDED while udev->dev is RPM_RESUMING,
the nested rpm_resume(&udev->dev, 0) sleeps forever in
TASK_UNINTERRUPTIBLE waiting for the same thread to finish
usb_runtime_resume().

This hangs the caller and blocks subsequent USB power management,
disconnect, or system suspend.  (The direct hid_hw_power(PM_HINT_FULLON)
calls in hid_asus_ally_reset_resume() and hid_asus_ally_init() hit the
same deadlock.)

During system resume after autosuspend, usb_resume() also runs
usb_resume_both() with runtime PM disabled, so these hid_hw_power() calls
fail with -EACCES and skip restoring turbo parameters.  Reset-resume
should use a no-PM helper like asus_kbd_set_report_locked() instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D13
