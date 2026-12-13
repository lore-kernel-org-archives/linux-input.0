Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198231;
	b=uaIwHiP1JiZ1lKeytRlRRcZWb9YAm9WG1S5VLXLIZOk2tLCOf34wG5E2S8Y1zZBSbiqo
	 BBZFqz7O9jyRf6hqbiDw6aykVYJ2t8JRG94i1JY+27l48MPK0EIdBq8zyVqMlJY3C7i80
	 HrQaRcLOh9x9a8rdLaeTrR3z2hyQjUYoKxC++RXx5ZaI6piPKgUmcD3fQY1Mc6/8yxexf
	 qXHGiYXMbkE8L85usGpUgXItsIh6IaP/Usz7sAhHXsHL2rA9fbe1MPMcFRxrapKVmWDHf
	 tg887yZyBXdutf0KRf2ncX2k8qu85w6Rooi+QDA3vus2dCckPOj80b0qD/Qkufc4ZwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t/QXO/bGVV6SbLsRxBaBFi4bly0j1Yb3fe33xObew9k=;
	b=pE0J3AU2+afhVjZ58RBlWdXXasszRD/4k7hkQvQoT4fA/gGcDVTnLx1S6BJBdHJbyrsO
	 KRmD0B5OpPythJ8GsDgGWPZ42LK0mdEwy+r5ySshWR0uBnovtXenVOx6yh4laler3hJse
	 f9mxaiKIhoxpWc8M5WpmTZ+tEzx7z4A2fbUzt4n+HmYqrx4GCWvFlCFrABtfWx8jkQO/n
	 4utf+1Q904nh8z6WXnnP14WadKUsj0xBgRRd46kN2oCBLbBIvqsckx7aUGufoweQ0ak2s
	 IO7EpM1DexcffIfPiD7NFV4XCVNkUdiZpsF4BNgyLCiQrN8QZUNWlEKwAGTCLU/Xj/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JubRs+GI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771E0606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JubRs+GI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E943F1F00936;
	Sun, 13 Dec 2026 21:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198231;
	bh=t/QXO/bGVV6SbLsRxBaBFi4bly0j1Yb3fe33xObew9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JubRs+GICiboEsDXxBohaXDLdMCcD807HRlfNjFV3WyoZDzAjfox164HffdIgih7Z
	 ZM/HEywSu0EH1TtyeFVhUiMVRXeBgcr/gGlfQ6NfTvyeWG/WEWzlRYeE9CNBemgUXf
	 CKzYgdo3aNUME/HIJc8YQJT/yo6mVQzg0dsl8PZfPfIRfCOVEw1DQXZmNhmwfH6/tK
	 /yPeSv5oB7n+Xd5WMjnnzzdZ4YUqoB8tUuluAs1AVKP0ld8Xa4+eIocMxymhxB4Zed
	 /UlXcJqDt4xumGn0GkxS8TEAifZLtpD4sWIj/T9KQxpmUhV5yd+dxffpTCU0LAdj4p
	 NHpN+96dQjRIA==
Message-ID: <sashiko-outbox-267312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 06/20] HID: asus: add vibration strength
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-7-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-7-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:43:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: hid_hw_power() in reset_resume deadlocks runtime PM
--

commit 250e60d101a2e7681c2b7c17f7b4fe12e7665ae3
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add vibration strength configuration

This commit adds left_vibration and right_vibration sysfs attribute groups
for configuring ROG Ally motor vibration intensity and restores the saved
values during hid_asus_ally_init().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 06b660c385767..bc02062d2bafc 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1399,6 +1565,18 @@ static int hid_asus_ally_init(struct hid_device *h=
dev)
>  			if (ret < 0)
>  				hid_warn(hdev, "Failed to apply Xbox controller mode: %d\n", ret);
>  		}
> +
> +		/*
> +		 * The MCU does not keep the vibration intensity across a reset:
> +		 * send the recorded values again.
> +		 */
> +		if (ally_prefs.initialized) {
> +			ret =3D ally_set_vibration_intensity(hdev,
> +							   ally_prefs.vibration_intensity_left,
> +							   ally_prefs.vibration_intensity_right);
> +			if (ret < 0)
> +				hid_warn(hdev, "Failed to restore vibration intensity: %d\n", ret);
> +		}
>  	}
> =20
>  	hid_hw_power(hdev, PM_HINT_NORMAL);

[Severity: High]
Can restoring vibration intensity in hid_asus_ally_init() deadlock runtime
PM during USB reset-resume?

ally_set_vibration_intensity() routes through ally_gamepad_send_packet() ->
asus_kbd_set_report(), which unconditionally calls
hid_hw_power(hdev, PM_HINT_FULLON) (as do hid_asus_ally_reset_resume() and
hid_asus_ally_init() directly).

When an autosuspended ROG Ally runs a runtime reset-resume, for example on
a write to left_vibration/intensity, re-entering runtime PM deadlocks the
resuming thread:

rpm_resume(&intf->dev, RPM_GET_PUT)
  rpm_resume(&udev->dev, 0)          /* runtime_status =3D RPM_RESUMING */
    usb_runtime_resume(&udev->dev)
      ...
      hid_asus_ally_reset_resume()
        hid_asus_ally_init()
          ally_set_vibration_intensity()
            ...
            asus_kbd_set_report()
              hid_hw_power(hdev, PM_HINT_FULLON)
                rpm_resume(&intf->dev, RPM_GET_PUT)
                  rpm_resume(&udev->dev, 0)  <-- blocks on RPM_RESUMING

This permanently wedges the resuming thread in TASK_UNINTERRUPTIBLE,
stalling the USB device and any later callers waiting on ally_prefs.lock.

During system resume from runtime suspend, the same hid_hw_power() calls
either fail with -EACCES under direct_complete (aborting reset-resume) or
hit the same RPM_RESUMING self-deadlock before usb_resume() marks
udev->dev active.

Using a no-PM report helper (calling asus_kbd_set_report_locked() under
asus_cmd_lock()) on the reset-resume path instead of hid_hw_power() would
avoid the recursion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D6
