Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198090;
	b=BX/y2M+0p03u+4asinIjVRHbl8LvptNkQQSW943PDdWMLLFAPSRywM/0z2YDouFguD19
	 SRG7Xf4SugaYLsJErBxXss7rLkKFBCPCb+rP0UKyQxN7FztsMcsECWLAX+Q/Wm2/aiRMo
	 gdO6lj5eMEV1YGubMXbf6xgq/YoUh8q3v3xMjNPBbKPYpXZAy/uSqPwvA029G9NTZL8N6
	 VSPqtnCMZjae6+2jRTQIHfFs30sNf2KypwiLTI6oCmQ5voweNqO/YerhqrmL1DNwK9o8h
	 s+3a2SjbUfnsP0kBdGw37/wXG7ETpJz+ffq8elHdV/mL8UqFpFDgl2vasiRmqQGnPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uxvciI/1oIFKx15fHW35z3QRhsWNPagrMX6tigKtQ4I=;
	b=0/gMzPgTWT+l5w0nzCf91HzgCRheYEiLJCI8nXaN9sNpCUBV47ODzv9WM7N66i+eRogL
	 xTLTfSZNCwgcvpugBrjBlaiSSSuxCUbpUFvceRNmUHJibGGDIUaayqd8mRNrP2zQc3mpl
	 SchywdsSXaPzaTmcA73bsjwN/2Ln+0Iwe+VO3+1ZPTL2jP9HF1mqGO/kJnZh5Ahx/wI8a
	 zEx+gbUKr2Z0sVVgNQYpso8O/wGm5tQsF7tBfmkgCWbw80yXiilWpjM5K58qAAuDArxc6
	 +dyJdND60ODqDaEdco3TFPnnk7vkiLmjhciDOWBCjq+CcFPMjK76jVEMxMOEm3YowDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQAXUtpC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936E4606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQAXUtpC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04A681F00936;
	Sun, 13 Dec 2026 21:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198090;
	bh=uxvciI/1oIFKx15fHW35z3QRhsWNPagrMX6tigKtQ4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dQAXUtpCzf3zQlKJo9qmcS14C9lhbqT20uXclFVVxB6hjVx+U0a8cQs48R+ekzNXe
	 KP1fHLU2WbT7opu4lMrop8UfLznSVwLiovP7HMOKR0rsYVNGhsYrPgpxygQLhi40M0
	 DmxJi+s94qcCyxggyarD3DPYXQIgG4yeUmbDgZeHpT+DIK9fZ8LImpeDQaQM6o7ATK
	 GD8yiKGaUbschrhFYAB9hb3VpXIcv6Rj5aiBP3eNPFsSzzi57SgHjOOcvGzlIEaYti
	 OFhJonoUh0f8VylbDQQCMopFtwb189Wtq6f0SDGp1GtCIpD3sobqJiEq6qMMMnoV02
	 Y8o3QiED2M74g==
Message-ID: <sashiko-outbox-267306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 09/20] HID: asus: add joysticks anti-deadzone
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-10-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-10-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:41:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: runtime PM self-deadlock in
  hid_asus_ally_reset_resume()
--

commit dab443c0fb97fbacb7a160227b064b57dc72eaa3
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add joysticks anti-deadzone configuration

This commit adds sysfs attributes to configure the left and right joystick
anti-deadzone values on ROG Ally devices and restores them in
hid_asus_ally_init().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 6565660835977..0c5b26eeae251 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1986,6 +2143,13 @@ static int hid_asus_ally_init(struct hid_device *h=
dev)
>  			if (ret < 0)
>  				hid_warn(hdev, "Failed to restore trigger ranges: %d\n", ret);
>  		}
> +
> +		if (ally_prefs.initialized && ally_prefs.anti_deadzone_support) {
> +			ret =3D ally_set_anti_deadzone(hdev, ally_prefs.left_anti_deadzone,
> +						     ally_prefs.right_anti_deadzone);
> +			if (ret < 0)
> +				hid_warn(hdev, "Failed to restore anti-deadzone: %d\n", ret);
> +		}
>  	}
> =20
>  	hid_hw_power(hdev, PM_HINT_NORMAL);

[Severity: High]
Can this self-deadlock runtime PM during a USB reset-resume?

hid_asus_ally_init() runs from hid_asus_ally_reset_resume(), and
ally_set_anti_deadzone() sends its report through ally_gamepad_send_packet()
-> ally_dev_set_report() -> asus_kbd_set_report(), which calls
hid_hw_power(hdev, PM_HINT_FULLON).  During a runtime reset-resume,
udev->dev is in RPM_RESUMING while intf->dev is still RPM_SUSPENDED:

rpm_resume(&intf->dev, ...)          /* intf->dev stays RPM_SUSPENDED */
  rpm_resume(&udev->dev, 0)          /* udev->dev =3D RPM_RESUMING */
    usb_runtime_resume()
      ...
        hid_asus_ally_reset_resume()
          hid_asus_ally_init()
            ally_set_anti_deadzone()
              asus_kbd_set_report()
                hid_hw_power(hdev, PM_HINT_FULLON)
                  rpm_resume(&intf->dev, ...)
                    rpm_resume(&udev->dev, 0)  <-- sleeps forever

Because udev->dev is already RPM_RESUMING, the nested rpm_resume() sleeps
uninterruptibly waiting for itself to complete, permanently hanging the
resume thread and leaving the USB device stuck.

The same deadlock also hits the direct hid_hw_power(hdev, PM_HINT_FULLON)
calls in hid_asus_ally_reset_resume() and hid_asus_ally_init().  To fix
this, the reset-resume path needs to skip hid_hw_power() and send its
restore reports through a no-PM helper analogous to
asus_kbd_set_report_locked().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D9
