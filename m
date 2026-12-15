Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303980;
	b=L4KCLBwmixwzA5cOLtX7/Gt4R51jg2ClwGs6r2rdUOncts2Tr44ktADmJqLqqFCkSc72
	 aoKdD+3J+lt2YJjq1eqjDBNqrp7EmgYAsx87Uk39qQSmXt/fFsjPMhztwBLTYjVmDowa1
	 skQspuNcMv0d2LIVZRN7j6N+hesVGvNLqrAkBR0CvRzzEj5otytEfeDplInj3UrAkFOvX
	 6Ge4B/g/N8xwLhV2ee7vUXkU4jlaPy5O9SHtigA/ZFV2mixfIvfyrNzDBzu1uoXZQ3v7D
	 IpDRktRJwmPnFXrsS+0F7mA4JMzQ3ow7XZX3ZNIW7MP8mp7IyGdm+1b+ovYGOO40v9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ndSD5w0ytiGG96avSX3snQWD9H3b683bb68RCiSJz1Y=;
	b=Js6Y/RdVTzcnVlk1qStDK5fewLMjkEUFJIPDD65Ox+/jVQjoKCtasDb7q/0DLC9IRWcg
	 ItsJZAEoq0MKG+5v8c9RIrMFYwsf3QcCennopVVHd5JkHbcdVEgAXEENPmX+zJbVlP8Nn
	 QZfzAcVGSA1OX8/UQ3kuuPbkNWPHslwPb8JCkoNnNyOAUv3fJnG+unBPgLM8m97MPvBnl
	 VvOdflGifG9fL9kBpt5TpaXUeHhIo00tq99e8JUjgSTCgGax5BJRpNGuGTzlsKgMw52i9
	 Dqcfe9LihyvpjojATSCiBEp3h5JgWt5A6Mf/hDTVuj9R839GchvtqQ21BT1MmSVUsWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoJRCsNr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A145F606A31F
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoJRCsNr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60EFF1F01565;
	Tue, 15 Dec 2026 03:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303980;
	bh=ndSD5w0ytiGG96avSX3snQWD9H3b683bb68RCiSJz1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OoJRCsNrsETZqNyJyr8HJIMl75iZC0PgtZh9rYZXPY1g1ISyxxueB8FJBjzYAROse
	 UBNvPKAI6ZXEeShUibDDZAHepLH8Y2RNmY+GXKnmbo+O0MSBo8XzDRQQIgzvrRQJjQ
	 KPaOwNS2Gtt7EgkbVYx9xxj0aeDkhxbPH1mS/UobIu7n4kaLFwCu/WZSF9zLn7Ik9G
	 CV+z/5SC9Iwlfjb3vXKkMh1pt410z3YD8X//m0BYx2n8KbCxVMaQuZeqTJDa6yesC3
	 x+5ASeeFgSnXIDn5BPBXfWH4CQlYxxocAlBJuE2Bsn/DhncpqdUUXepqjhf8WRhkbi
	 rpS/KTkVZdlPQ==
Message-ID: <sashiko-outbox-269893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 06/20] HID: asus: add vibration strength
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-7-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-7-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:06:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: hid_hw_power() in ally_resume_work_fn() races
  usb_resume()
--

commit 1e84fe8ad3dd18e1a37c94801f3c3b91beb777df
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add vibration strength configuration

This commit adds sysfs attributes under left_vibration and right_vibration
to configure the ROG Ally motor vibration intensity and restores the stored
values in hid_asus_ally_init().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index c6889b0fe2fa5..168df03429323 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c
[ ... ]
> @@ -1460,6 +1626,18 @@ static int hid_asus_ally_init(struct hid_device *h=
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
Can restoring vibration intensity from hid_asus_ally_init() race with
usb_resume() or silently fail during system resume?

hid_asus_ally_reset_resume() schedules resume_work on the non-freezable
system_wq with zero delay, so ally_resume_work_fn() can run while
usb_resume_both() is still resuming the composite device's interfaces.
If the device was autosuspended before sleep or hibernation, udev->dev is
still RPM_SUSPENDED and udev->reset_resume is still set:

CPU0 (dpm_resume)                CPU1 (kworker)
usb_resume()
  usb_resume_both(udev, msg)
    ...
    hid_asus_ally_reset_resume()
      schedule_delayed_work(...)
                                 ally_resume_work_fn()
                                   hid_asus_ally_init()
                                     hid_hw_power(PM_HINT_FULLON)
                                       rpm_resume(&udev->dev, 0)
                                         usb_runtime_resume()
                                           usb_resume_both(...)
                                             usb_reset_and_verify_device()
                                               <-- concurrent port reset
  pm_runtime_set_active(&udev->dev)

When direct_complete is false (as on hibernation restore), hid_hw_power()
in hid_asus_ally_init() and in ally_set_vibration_intensity() ->
asus_kbd_set_report() enters usb_runtime_resume() and runs a concurrent
port reset without device_lock(&udev->dev).

When direct_complete is set on the USB interface instead, runtime PM on
intf->dev stays disabled until device_resume(&intf->dev) runs.
hid_hw_power() then returns -EACCES, hid_asus_ally_init() aborts, and
ally_resume_work_fn() discards the error, silently dropping the restore.

Using a no-PM locked report helper (calling asus_kbd_set_report_locked()
under asus_cmd_lock(hdev)) for ally_set_vibration_intensity() and the other
restore helpers would let hid_asus_ally_reset_resume() restore the settings
synchronously without calling hid_hw_power().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D6
