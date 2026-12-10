Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926629;
	b=hwFRc4lBP2Qwxqog1Qw/9qOleuFcP12yq5lydN7+FN1c2Cvlal8kXFv43Lb8vGj5ct1L
	 bE+0u+8XzhUavA02eU0sVQTmLZLXme1NtX5DO/xkP4pxJ3RI3ECTqtpxBXo2uitskAzop
	 MsguCw6pIg714zkSF0faZob7pR4d2/FkQHLB4+PJVJjxhZ192wSFKR7nzW3dInEfwCBkP
	 2eFfQ9XM2hsIilif0TnEtok7Bpv/PYUGu5znbKKyIZxx5G88g8qJm5ExRLHxN8uXJ7uqb
	 XnoF6ORfTOwxxNaccsTZ47r8Pr9zINqnWQT/ywYWaSQKJcDwUzFrrGVryLpBKrJB5fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S+zW1Rc1OoRIdPdqRf77E4m/ykKtQYZAlYz+vRkgkxU=;
	b=f1DgsXXPhYMbhwRtPheblO9kUTN3xb1f3Qgl8ZgCvJ6y/abtEYgaF1UtkS9U+7SaTL2H
	 eRPrhF2sJamBLuXFulgnNus7YRzUERvvOtQoQdOlmcUQGEE7L+HU3QuNF7+5FNk9z4kl7
	 lIjtLUuxUN7MG/D9vxhovM12PLmQN5COpwdyUlMgs4eafpxARihZwsZWg6BWvVFb94MB+
	 6ZqeGKWaxLptbqpaPsrbbxWHh+Mt0qLRH/kzYwPan48mAFDkMrMT8rYXjl7GIaHrh29hJ
	 v6hHizAsUz6rq8X61GQ9M2DRhCIPPQB7qCVmjcYVAX55t6LlTl/VQZGVRqTbaBjt/iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVgUY1KO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B322606A334
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVgUY1KO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F47E1F0092B;
	Thu, 10 Dec 2026 18:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926628;
	bh=S+zW1Rc1OoRIdPdqRf77E4m/ykKtQYZAlYz+vRkgkxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EVgUY1KOWYwfZaCNohRy9O5jj8k5gvhSsa7VHkDy8AUm6jVJPv56heDlwiIu4QtAy
	 jE2my2rNqVN3UaNqs6XHdXNFnsejMUN/SqSNOcv5U1id9p+fQ7Tk4bEUBO26Pxhk6O
	 xmOrtrkJWhi2i7OWFDaqSG9YYgKTZ9MjRFB+tMna7cDLEbvwNltE7QeykI5MpbmCEm
	 CycW+8CW68QQGbqDbp+VRe5VUZxjkzfEYnQFzIwX5D5kQJhe7YJhhqiHJhPtGE8hT3
	 dxtKhaRT5nDO7r9wyI/+SFjxiHf0QkaIJd5i8AEOuuk/+Oq9wYYhlArtgKqE6DEBSf
	 EsFeUbnqf0htA==
Message-ID: <sashiko-outbox-261819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 05/19] HID: asus: add vibration strength
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-6-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-6-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:17:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: deadlock between ally_prefs.lock and runtime PM in
  intensity store
--

commit 09fb298d632df52387b08feb33805ad4eb9dd253
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add vibration strength configuration

This commit adds left_vibration and right_vibration sysfs attribute groups
to configure the ROG Ally gamepad motor vibration intensity, and restores
the saved values on device initialization.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 08465666b49c0..28ed44b490eaf 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1014,6 +1020,149 @@ static ssize_t xbox_controller_store(struct devic=
e *dev,

[ ... ]

> +static ssize_t ally_vibration_intensity_store(struct device *dev, const =
char *buf,
> +					      size_t count, enum ally_vibration which,
> +					      const char *group)
> +{
> +	u8 value, v[ARRAY_SIZE(ally_vibration)];
> +	struct hid_device *hdev =3D to_hid_device(dev);
> +	size_t i;
> +	int ret;
> +
> +	ret =3D kstrtou8(buf, 10, &value);
> +	if (ret || value > ASUS_ALLY_VIBRATION_INTENSITY_MAX)
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &ally_prefs.lock) {
> +		for (i =3D 0; i < ARRAY_SIZE(v); i++)
> +			v[i] =3D *ally_vibration[i];
> +		v[which] =3D value;
> +
> +		ret =3D ally_set_vibration_intensity(hdev,
> +						   v[ALLY_VIBRATION_LEFT],
> +						   v[ALLY_VIBRATION_RIGHT]);
> +		if (ret < 0)
> +			return ret;
> +
> +		*ally_vibration[which] =3D value;
> +	}

[Severity: High]
Can calling ally_set_vibration_intensity() under ally_prefs.lock deadlock
with USB runtime PM reset-resume?

ally_set_vibration_intensity() calls asus_kbd_set_report(), which calls
hid_hw_power(hdev, PM_HINT_FULLON) and rpm_resume() on the parent USB
device.  When the device autosuspends and resumes with reset_resume set,
hid_asus_ally_reset_resume() takes ally_prefs.lock during resume:

CPU0                              CPU1
----                              ----
lock(&ally_prefs.lock)
                                  usb_runtime_resume() (RPM_RESUMING)
rpm_resume(&udev->dev)  <-- waits
                                  lock(&ally_prefs.lock)

 *** DEADLOCK ***

CPU0: ally_vibration_intensity_store() -> ally_set_vibration_intensity()
      -> asus_kbd_set_report() -> hid_hw_power(hdev, PM_HINT_FULLON)
CPU1: usb_runtime_resume() -> usb_resume_interface() -> hid_reset_resume()
      -> asus_reset_resume() -> hid_asus_ally_reset_resume()

If the store path itself triggers usb_runtime_resume() with
udev->reset_resume set, the same thread also self-deadlocks re-acquiring
ally_prefs.lock in hid_asus_ally_reset_resume().  Either case permanently
hangs the sysfs writer and wedges USB runtime resume.

Acquiring the runtime PM reference with hid_hw_power(hdev, PM_HINT_FULLON)
before taking ally_prefs.lock (and releasing it after unlocking) avoids
both deadlocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D5
