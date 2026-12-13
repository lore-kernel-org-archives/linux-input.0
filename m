Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197999;
	b=fzJ7ZGr8xsV+odO2v3K7my6rNF+4dDVqweB7eubSBD9FJmG5p2wPlenX9NZUmY6Ut1HW
	 WnVFcTDayRLzwPrF7EZruipR178n9HPY+jd0Ndrr70jrWh5fINScdw3Q8Gewo1fGrvgEg
	 qV6q1g/D6QjWd7DGWag3G/h3Xoi1p972cFpgyKhPRPKkNjY0lvT7hHcwDyoaBPGpaA5D3
	 bI+iIiL5iI/7CzcFBaQwX703x0DK/WCgZR6G3nETUvBMVfxGbqtI6mtxDZeg6B30zXSIz
	 MrxWgIBQ0ntFafx2mJwfEwU6ZkupH5/R5zf2Zn+M92ldN8Q7aNdoH59HxaDFhYC8hFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DfP7nYv4g4RcUF7z4mlraFtlij5Cbevgwq/ZsHlK8bw=;
	b=FyVv98PwBPS3KFDZStG/J0EA7fBN8V1Boh4iyeyPzczgGzQCM1PbOQW2Kzxi//XETRWy
	 FMZCa8FRxXwsDWGNiS4qQyTchuU8t0i1ar/4Dcvm8FglTTlUMMQdnaunYLu2WYwDR1tQD
	 Rc+kRdgr5mi7wLTSGipRy0t4Hqz9YM36XJkHft73dBFhLR2J0TKnRy35elSVujh1A6ml2
	 gWn3UMnKjrQyk0gs0p81S3TPmn/IDz4sCoBbrb5W3chMmTwB+4eRkUaudBkl1p6mMn6b1
	 D7ctxq55ralMIlRjEnR4uXSsaPfwBtgykoRtXYayDmsWgNeTcVp/fbXIOBa003htEUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSRZviBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D510606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSRZviBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A691F01562;
	Sun, 13 Dec 2026 21:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197999;
	bh=DfP7nYv4g4RcUF7z4mlraFtlij5Cbevgwq/ZsHlK8bw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FSRZviBT2Y/noH2HOFr/nPAouNIql0rCxynjKdN8JjcjKFCSZgjsP+u50zS/mQb0Z
	 W9wvPf0ULn+h/Zd1Vb0QTAR/9FBo5nROoFh0iJbUxy52d01HqKLBYYBftvjukMaDEa
	 kzTA+xC1kTPzIbw+6hkp5B3exhEzfe6vaKtAMgEm2PkfAW8KVnX0CpJQUHfJL8IxVG
	 k/CG8PxtbULnGdQrXSJKiNUk+TmCq8QuzoZymt2pI1zmTld668Eijeqn8jO66nlopB
	 ulfCwFQnr5uWYkZMUlAnFOE+l16HqxW1qO2yAlzpFTfUrhWy0BO8vnaF9xZm3hmIKM
	 Zq3IiccygLWow==
Message-ID: <sashiko-outbox-267304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 12/20] HID: asus: add support for gamepad mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-13-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-13-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:39:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: runtime PM self-deadlock in
  hid_asus_ally_reset_resume()
--

commit 7464e4e2e7638734ed07f816bb301a1af676b77a
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for gamepad mode

This commit adds gamepad_mode and gamepad_mode_index sysfs attributes to
switch ROG Ally devices between gamepad and desktop modes and restores the
configured mode in hid_asus_ally_init().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 1d26878d5f548..7f1fb684009e7 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -2550,6 +2679,12 @@ static int hid_asus_ally_init(struct hid_device *h=
dev)
>  			if (ret < 0)
>  				hid_warn(hdev, "Failed to restore right response curve: %d\n", ret);
>  		}
> +
> +		if (ally_prefs.initialized) {
> +			ret =3D ally_set_gamepad_mode(hdev, ally_prefs.gamepad_mode);
> +			if (ret < 0)
> +				hid_warn(hdev, "Failed to restore gamepad mode: %d\n", ret);
> +		}
>  	}
> =20
>  	hid_hw_power(hdev, PM_HINT_NORMAL);

[Severity: High]
Can calling ally_set_gamepad_mode() from hid_asus_ally_init() deadlock
runtime PM during USB reset-resume?

When an autosuspended ROG Ally USB HID device undergoes reset-resume,
hid_asus_ally_reset_resume() calls hid_asus_ally_init().  From there,
ally_set_gamepad_mode() sends its feature report through
asus_kbd_set_report(), which calls hid_hw_power(hdev, PM_HINT_FULLON):

rpm_resume(&udev->dev, 0)         /* udev->dev becomes RPM_RESUMING */
  usb_runtime_resume()
    ...
      hid_asus_ally_reset_resume()
        hid_asus_ally_init()
          ally_set_gamepad_mode()
            ...
              asus_kbd_set_report()
                hid_hw_power(hdev, PM_HINT_FULLON)
                  usb_autopm_get_interface(usbhid->intf)
                    rpm_resume(&intf->dev, RPM_GET_PUT)
                      rpm_resume(&udev->dev, 0)  <-- blocks forever

Because USB interfaces use pm_runtime_no_callbacks() and intf->dev is
still RPM_SUSPENDED, rpm_resume(&intf->dev) synchronously invokes
rpm_resume(&udev->dev, 0), sees RPM_RESUMING, and sleeps indefinitely in
TASK_UNINTERRUPTIBLE waiting for itself to finish resuming.

hid_asus_ally_reset_resume(), ally_gamepad_check_ready(), and
hid_asus_ally_init() also call hid_hw_power(hdev, PM_HINT_FULLON) on
this path.  Like asus_kbd_init(), the reset-resume restore path should
use asus_kbd_set_report_locked() under asus_cmd_lock(hdev) instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D12
