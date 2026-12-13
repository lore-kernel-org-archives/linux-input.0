Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198269;
	b=StJRYm86MgxvNX46U0ZK1c7kBaoxjx29dPJu6Ca6ahX51oJ28Lp8h8uc3XWNNuQ57lix
	 Wvc7Vw+CR+q0rIlPuSI/K1UjldKdaggpRrNTRINtBR8exBdR7PmrV55g+S4YLFy9dyB+S
	 fmVIerDXB0ByRcEtJ/rW5rfzkJIdxSOxI8IYjaUQrAykm7jGKQJjkSF1FSlxCIgkfP/6u
	 Mev1HR5wS3R89mJ+9KCPbrFjnHXngAZ7WJfDzZd8LzD45TfH69s3IwN/eg8JtJ3NpZsL3
	 hER4Vs/T+pdG3fAp6y0ILa7InCuhYqbAKMkrCF/ZFIy1f/5MCD8+4w17Chh4oiWlSOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2B8mpZ/o8vHsi6tKU4rlhF1sPnJWjS9tFzFkLT6quso=;
	b=0FHff8MaMLCjrTaHVe+Higbf0CBs+tw9P5TcTZiAyHLFyAcf57qQ6X/acrZYWfnpNi3b
	 ccRDvr757Q21pbJN7qn+eimG9kri6Fa4Xb3OzqZT9tvkx+dKTlYw0db4WwKrefcUkrhNo
	 esW07Pe4e/rgHVkKwVWMEyeZ0tFvj6MxjSvkxPVHT0wdZUvi5aRFvjvGje+YrsEuXJLAA
	 i9JpTkuo4eblD/nY2x+E9a3aeLQ8NxUHkMflXnb4iqh67CeoUzIhme0TdlgnFyDgrprtp
	 zlYcpdXQ/GFj5w+exyzabj5ooEJ44M9zj4EhPn26WvdhrD+HLFteE+MA8JE09yVG6pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJZEwkV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC56606A69C
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJZEwkV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D199D1F01573;
	Sun, 13 Dec 2026 21:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198269;
	bh=2B8mpZ/o8vHsi6tKU4rlhF1sPnJWjS9tFzFkLT6quso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CJZEwkV3RtdrR5CaSkDb1racB1Lts7ZBGu3bUBkiW2Q3XXecfw3sQKyq7TiFv4lAT
	 UC43CxQ3LnQJkKMCBfrGdraZOmGaFfksM2HQDojFxCpRkfMimjg9vYrlpXnFlsvIyX
	 ugKfh5Re2M9RS9I3HsCj7+7LFg1J90HI8poTa38zv4i0hevkUXJX0a+J51oit5AXdO
	 uop+ReF4r5Cxb4e2rw4LKD8b55z16637s7SpMp9iJk7D33gTeWP5902mKWw8zRiC1I
	 gdNpDpZvx+8NcUGW9Iot4uX797Cq9otUv9mE6TK7aw+92+tziOD5nlVFyRyVo9dajS
	 c/mOVd8BsIhdA==
Message-ID: <sashiko-outbox-267313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 05/20] HID: asus: add gamepad configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-6-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-6-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:44:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] HID: asus: runtime PM self-deadlock in
  hid_asus_ally_reset_resume()
- [Medium] HID: asus: unreliable 0x0D report length lookup in
  hid_asus_ally_init()
- [Low] HID: asus: ally_check_capability() ignores short GET_REPORT
  reads
- [Low] HID: asus: hid_asus_ally_probe() ignores hid_asus_ally_init()
  failure
--

commit 3e48af9f1427799246771f412d1b6e2b1aa09c0e
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add gamepad configuration

This commit adds ROG Ally gamepad capability detection, persistent
configuration state, and the xbox_controller sysfs attribute, and
updates hid_asus_ally_reset_resume() to wait for MCU readiness before
re-applying configuration.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 0625cc7bc8988..06b660c385767 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -876,6 +890,307 @@ static int ally_get_endpoint_address(struct hid_dev=
ice *hdev)

[ ... ]

> +static int ally_check_capability(struct hid_device *hdev,
> +				  enum ally_command_codes check_cmd)
> +{
> +	const u8 payload[] =3D {};
> +	size_t buf_len;
> +	int ret;
> +
> +	u8 *buf __free(kfree) =3D ally_alloc_cmd(hdev, check_cmd, payload,
> +					       sizeof(payload), &buf_len);
> +
> +	if (!buf) {
> +		hid_err(hdev, "Failed to allocate buffer for capability check.\n");
> +		return -ENOMEM;
> +	}
> +
> +	if (buf_len < 5) {
> +		hid_err(hdev, "Capability check response too short.\n");
> +		return -EINVAL;
> +	}
> +
> +	ret =3D ally_gamepad_send_receive_packet(hdev, buf, buf_len);
> +	if (ret < 0) {
> +		hid_err(hdev, "Failed to check capability 0x%02x: %d\n", check_cmd, re=
t);
> +		return ret;
> +	}
> +
> +	return buf[1] =3D=3D HID_ALLY_FEATURE_CODE_PAGE && buf[2] =3D=3D check_=
cmd &&
> +	       buf[4] =3D=3D ASUS_ALLY_CAPABILITY_SUPPORTED;
> +}

[Severity: Low]
Can a short GET_REPORT transfer here be silently treated as an unsupported
capability?

The buf_len < 5 check only validates the HID descriptor length, while
ally_gamepad_send_receive_packet() zeroes buf and returns the actual byte
count from usbhid_get_raw_report().  If the device returns fewer than 5
bytes, buf[4] stays zero and ally_check_capability() returns 0 instead of an
error, latching false in ally_prefs so later sysfs accesses fail with
-EOPNOTSUPP.  Checking ret < 5 and returning -EIO would catch short reads.

[ ... ]

> @@ -1055,19 +1370,39 @@ static int hid_asus_ally_init(struct hid_device *=
hdev)
>  {
>  	int ret;
> =20
> +	ret =3D hid_hw_power(hdev, PM_HINT_FULLON);
> +	if (ret < 0)
> +		return ret;
> +
>  	/*
> -	 * Only the Ally X gets a gamepad node whose rumble is driven by this
> -	 * driver; on the first-gen Ally xpad handles rumble, so there is no
> -	 * force-feedback output report to silence. Failure at this point is
> -	 * non-critical. The packet goes to this interface.
> +	 * The sysfs attributes are already live when this runs: hold the
> +	 * lock across both feature report transfers so they cannot
> +	 * interleave with the set report of xbox_controller_store().
>  	 */
> -	if (hdev->product =3D=3D USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY_X) {
> -		ret =3D ally_gamepad_send_packet(hdev, ally_force_feedback_off,
> -					       sizeof(ally_force_feedback_off));
> -		if (ret < 0)
> -			hid_err(hdev, "Ally failed to init force-feedback off: %d\n", ret);
> +	scoped_guard(mutex, &ally_prefs.lock) {
> +		/*
> +		 * Only the Ally X gets a gamepad node whose rumble is driven by
> +		 * this driver; on the first-gen Ally xpad handles rumble, so
> +		 * there is no force-feedback output report to silence. Failure
> +		 * at this point is non-critical. The packet goes to this
> +		 * interface.
> +		 */
> +		if (hdev->product =3D=3D USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY_X) {
> +			ret =3D ally_gamepad_send_packet(hdev, ally_force_feedback_off,
> +						       sizeof(ally_force_feedback_off));
> +			if (ret < 0)
> +				hid_err(hdev, "Ally failed to init force-feedback off: %d\n", ret);
> +		}

[Severity: Medium]
Can sending ally_force_feedback_off[] through ally_gamepad_send_packet()
fail with -EINVAL on ROG Ally X because of the report ID 0x0D length lookup?

ally_force_feedback_off[] starts with FEATURE_REPORT_ID (0x0D), and
ally_gamepad_send_packet() -> asus_kbd_set_report_locked() queries
asus_report_len(hdev, 0x0D) and returns -EINVAL if the descriptor does not
report at least 9 bytes.  As documented in mcu_request_version(), reading
the feature report length for 0x0D on the ROG Ally MCU is unreliable, so
this call fails to silence force feedback on probe and reset-resume when
that lookup misses.

Later commit "HID: asus: add support to force feedback" sends 0x0D as an
output report on HID_ALLY_X_INTF_IN instead, while leaving this
feature-report call in hid_asus_ally_init() unchanged.

[ ... ]

> @@ -1162,6 +1500,12 @@ static struct ally_intf *hid_asus_ally_probe(struc=
t hid_device *hdev)
>  			return ERR_PTR(ret);
>  		}
> =20
> +		ret =3D ally_prefs_setup(hdev, intf);
> +		if (ret < 0) {
> +			hid_err(hdev, "Failed to create Ally cfg: %d\n", ret);
> +			return ERR_PTR(ret);
> +		}
> +
>  		hid_asus_ally_init(hdev);
>  		break;

[Severity: Low]
Should hid_asus_ally_probe() check the return value of hid_asus_ally_init()?

hid_asus_ally_init() can now return an error without logging when
hid_hw_power(hdev, PM_HINT_FULLON) fails, which silently skips
ally_force_feedback_off and ally_set_xbox_controller() while the sysfs
attributes already created by ally_prefs_setup() report the unapplied
defaults.  If probe is changed to fail on init error, it will also need to
clean up sysfs or run hardware init before creating the sysfs group.

[ ... ]

> @@ -1195,6 +1539,30 @@ static int hid_asus_ally_reset_resume(struct hid_d=
evice *hdev, struct ally_intf
>  	if (ep !=3D HID_ALLY_INTF_CFG_IN)
>  		return 0;
> =20
> +	ret =3D hid_hw_power(hdev, PM_HINT_FULLON);
> +	if (ret < 0)
> +		return ret;
> +
> +	/*
> +	 * The sysfs attributes stay live across suspend: hold the lock while
> +	 * running the ready handshake so xbox_controller_store() cannot
> +	 * interleave its set report between the check-ready set and get
> +	 * report, or send a command before the MCU is ready. Release before
> +	 * hid_asus_ally_init(): it takes the lock itself and re-applies the
> +	 * stored configuration, so a store landing in between is applied
> +	 * against an MCU that already passed the ready check and is then
> +	 * restored by the init itself.
> +	 */
> +	scoped_guard(mutex, &ally_prefs.lock)
> +		ret =3D ally_gamepad_check_ready(hdev);
> +
> +	hid_hw_power(hdev, PM_HINT_NORMAL);
> +
> +	if (ret < 0) {
> +		hid_err(hdev, "ROG Ally device is not ready: %d\n", ret);
> +		return ret;
> +	}
> +
>  	return hid_asus_ally_init(hdev);
>  }

[Severity: High]
Can calling hid_hw_power(hdev, PM_HINT_FULLON) from
hid_asus_ally_reset_resume() self-deadlock in runtime PM?

On USB HID devices, hid_hw_power(PM_HINT_FULLON) calls
usb_autopm_get_interface() -> rpm_resume(&intf->dev), which resumes the
parent USB device when it is not yet RPM_ACTIVE.  During a runtime
reset-resume, udev->dev is already in RPM_RESUMING:

rpm_resume(&udev->dev)
  udev->dev.power.runtime_status =3D RPM_RESUMING
  usb_runtime_resume()
    usb_resume_both()
      hid_reset_resume()
        asus_reset_resume()
          hid_asus_ally_reset_resume()
            hid_hw_power(hdev, PM_HINT_FULLON)
              usb_autopm_get_interface()
                rpm_resume(&udev->dev)  <-- blocks forever on RPM_RESUMING

The same self-deadlock also happens on system resume of an autosuspended
device because usb_resume() runs usb_resume_both() before marking udev->dev
RPM_ACTIVE or clearing udev->reset_resume.  Note that
ally_gamepad_check_ready() -> ally_gamepad_send_receive_packet() and
hid_asus_ally_init() (directly and via asus_kbd_set_report()) also call
hid_hw_power(hdev, PM_HINT_FULLON), so the reset-resume path needs transfer
helpers that skip hid_hw_power(), like asus_kbd_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D5
