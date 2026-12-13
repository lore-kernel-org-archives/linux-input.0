Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198115;
	b=ah04YH9FWXsW8JbZTj+9xh3pK/y3usLvMtiv4WMzyoNJXsVBkf+vnAjNDwrjujPB0707
	 4h5jm26OSOWdWhHYjuKDLsRkqXNbHgD9UnzI/RyMzWI30DSCcIXxv731lbPjBplnHYVEc
	 76osce9i6AFeJHSsohYdwaauY08orr2rKI4GLaQAe+su2CVxZkKB5vZIknG79F89x2Ic+
	 3urQtvBrAs1uujqbpfvAxTS3BQwriuf/wjcQbOi+6gWxUzckv8Za9QcbIsqw/cZU15Mue
	 GszGVhJHARnoua8kCmfcXUVy21WNYtKm3z6qQaNxrFsnfthNiryVU4QSUDdGQ/Tik8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vAMXuB1H1gSsWue9T+RxL6/hPoZBV8ZkKCSX1IwL+2c=;
	b=pdiOVgeSTXQh9u9UiTAWMfD8Y5EY/M1imniYaQwvh39jgpnKUY7kkpZRJpw2lOb5vqzQ
	 nnZRKhlp2oIQwF2w+oeto04Z4bOFava02ksd3tT0YukYoTBtBHLmhlk1HE5HaeqahdeVu
	 OaRMI/TXULV2v5Nw1yoXttle174nEWpgIoVdGJrEiCrDfZR8fa9dR8P3VHQG5euOoBgCD
	 rBOF9UEv3jiLNh1wXRVjKNX5a7QPnysw9Ew1HV0d3dSOxci79klHI+UYPDLsIslOAQsKt
	 FCFtr46Xj8eYHPI7a5SZD0xhta48US9tS8MalLSi3omHzI425kzHMzcUe88t4CJ+e6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFKhtACr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177CB606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFKhtACr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97E5B1F01562;
	Sun, 13 Dec 2026 21:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198114;
	bh=vAMXuB1H1gSsWue9T+RxL6/hPoZBV8ZkKCSX1IwL+2c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oFKhtACrLVa7hTO1ZEiK1pBinBdWVa6Zsv3cYnHDORrmq83YCtx8HPZTyxWmIxB59
	 HJBm0N5+pNhGFvyll9eU5zKFRrjwsUNFrvCfKYJ8qdy34i4cr3JKfOjoEvrr2JK/M2
	 el/EMzWn5GMnIuj9JlzgI1F0HktxDeduFMIi9rMfxwaLMqJiLq3wf07X5j4oCfEkTV
	 nJP5fhAKM6r1VycNDB0l4pbGueRq7VzOVV+UbFntSUe//dlTfzw4OPvoJvAFm/w1Zg
	 BpiTGwPvursvIKtpVqzUeUGDCi3Q4K5NArCXMDtCGR7zNMOBZzhXHQNzAWVlrUvUXZ
	 EjvtwDDZ5DGQg==
Message-ID: <sashiko-outbox-267309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 08/20] HID: asus: add triggers inner and outer range
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-9-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-9-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:41:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: USB runtime PM self-deadlock on reset_resume via
  hid_hw_power()
--

commit 2ac3fe12e8a43402ee46727bb5d2f95bc48340bb
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add triggers inner and outer range configuration

This commit adds sysfs attributes and restore handling for configuring the
left and right trigger inner and outer ranges on ROG Ally devices.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 472b30af43789..6565660835977 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1860,6 +1975,17 @@ static int hid_asus_ally_init(struct hid_device *h=
dev)
>  			if (ret < 0)
>  				hid_warn(hdev, "Failed to restore joystick thresholds: %d\n", ret);
>  		}
> +
> +		if (ally_prefs.initialized && ally_prefs.user_cal_support) {
> +			ret =3D ally_send_calibration(hdev, CMD_SET_TRIGGER_RANGE,
> +						    ally_prefs.left_trigger_min,
> +						    ally_prefs.left_trigger_max,
> +						    ally_prefs.right_trigger_min,
> +						    ally_prefs.right_trigger_max,
> +						    "trigger ranges");
> +			if (ret < 0)
> +				hid_warn(hdev, "Failed to restore trigger ranges: %d\n", ret);
> +		}
>  	}
> =20
>  	hid_hw_power(hdev, PM_HINT_NORMAL);

[Severity: High]
Can this self-deadlock in USB runtime PM when hid_asus_ally_init() runs
from reset_resume?

When the ROG Ally USB device is runtime-suspended and undergoes a
reset-resume (for example from a sysfs write via ally_cal_store()),
udev->dev stays in RPM_RESUMING while the reset_resume callback runs.

Calling ally_send_calibration() here reaches asus_kbd_set_report() via
ally_gamepad_send_packet() -> ally_dev_set_report(), which calls
hid_hw_power(hdev, PM_HINT_FULLON):

ally_cal_store()
  hid_hw_power(hdev, PM_HINT_FULLON)
    rpm_resume(&intf->dev, 0)
      rpm_resume(&udev->dev, 0)  [sets RPM_RESUMING]
        usb_runtime_resume() -> ... -> hid_asus_ally_reset_resume()
          hid_asus_ally_init()
            ally_send_calibration(..., CMD_SET_TRIGGER_RANGE, ...)
              ... -> asus_kbd_set_report()
                hid_hw_power(hdev, PM_HINT_FULLON)
                  rpm_resume(&intf->dev, 0)
                    rpm_resume(&udev->dev, 0)  <-- sleeps forever

Because intf->dev is still RPM_SUSPENDED and its parent udev->dev is
RPM_RESUMING, the nested rpm_resume(&udev->dev, 0) blocks uninterruptibly
on udev->dev.power.wait_queue waiting for itself to finish resuming,
permanently wedging the device.

hid_asus_ally_reset_resume(), hid_asus_ally_init(), and
ally_gamepad_send_receive_packet() also call hid_hw_power(PM_HINT_FULLON)
on this path; the reset_resume path should avoid taking runtime PM
references.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D8
