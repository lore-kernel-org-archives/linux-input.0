Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926423;
	b=UEcOhe5OABEgxTsoOI4nP2xOxuX9RiVPL1+ofA+9T6yDAQDhcjocHbNX7pXF4IsjupF4
	 20X23ldJ4iEflRoGSft71a3OijmiGKr0cRdmbF5H8ETswGnUUpylM7Qom2Eru3L1RbU2b
	 uaxmBf8ZmFLBUAwGTz+a+eoMjBrwEWRLAsyWNPm6QPuc+1BAqs8QO370xyxWwL8y3YhIg
	 kzftB3YIeZd9/J371K9etoHUB9bK6D4BJzPJtNDe9RS/vmCvaxKdosz+iXXeY/Uv8bUO8
	 oOjbhSgGwj8URO4dW48ruiC26UoVkKQA5m49QyFzMwOz2/UFuChanVFS3i0YpNneGSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xQn20gD/epMBevGPcnyapnNbaT7/UzaAZRJ+04k6Feo=;
	b=ldZ8QBo0Nis87V+JzgI711hCtqsxh146D5KRtga/1FE08elR1nZXe6yM5Qq1tY6Nzwhz
	 LqPJl0WWpwaBOHgMMwCQJ+aURi/ZiNj3OUuj12giqQYAlRCMQSWcLfX5bbN7F83H8pXa8
	 gv3XO+AKh7Qfs2DbDNoBBILAOG0CL7h1CeNngvgSvuNBt1DX0AXojfKheBJYDGCp3y9xL
	 uRDGSn6Q27tnWZI4gXWoQ5MolUXKDu9uCztp4bHqxYNTWx09x7cSjMNdNGxb2JcATwqEW
	 /weHgKEVzLCxpYr26bMkOMyYEhIXuvgikrZ+gYBSRdDK8UkDCIDGeK8kRsVqVw6enhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5kEWi0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CF6606A32D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5kEWi0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3067A1F00936;
	Thu, 10 Dec 2026 18:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926423;
	bh=xQn20gD/epMBevGPcnyapnNbaT7/UzaAZRJ+04k6Feo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H5kEWi0t04A9VXqwSvyhoClNs6SdBxZ3ameyJZ3hEJRWwNFm5icFkRHiy425qvsem
	 xCpOahlgJhuu+FMY6mL/CyiN+oxy2CGZGNLtAbSIbIQSIo2OMnFIyRYU/VutY+6f0P
	 UAG/KmXE8ufW6L650zNvi3HMzimcZ35kel75g8fyQAcc5e+kgXRSTU8ny/8WwlkjJ4
	 9i9OQ7hSI60Ax4dQTjwwxF6TtnNlfVG3NL6SglIjhAmsQYRGnDEjXnCWbkbM2gf3+U
	 KNN/cYpH5bIXcUSHtcCpX2eB7tOUjaOL13yOt53MAx+7I0EzyFKf6vuaoxacoQrIB0
	 b3DGgpORQLS0Q==
Message-ID: <sashiko-outbox-261811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 11/19] HID: asus: add support for gamepad mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-12-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-12-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:13:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: deadlock between ally_prefs.lock and USB runtime PM
  resume
--

commit a656f86da95f299ac59458d3ad6dad810f7d03c1
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for gamepad mode

This commit adds the gamepad_mode and gamepad_mode_index sysfs attributes
for ROG Ally devices to switch between gamepad and desktop modes, and
restores the saved gamepad mode in hid_asus_ally_init().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index e55aaf96ba76c..8a5bf80e920f4 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +static ssize_t gamepad_mode_store(struct device *dev, struct device_attr=
ibute *attr,
> +				  const char *buf, size_t count)
> +{
> +	struct hid_device *hdev =3D to_hid_device(dev);
> +	u8 mode_byte;
> +	int mode, ret;
> +
> +	mode =3D sysfs_match_string(ally_gamepad_mode_text, buf);
> +	if (mode < 0)
> +		return mode;
> +
> +	/* The text index maps to the byte the MCU accepts. */
> +	mode_byte =3D ally_gamepad_mode_value[mode];
> +
> +	scoped_guard(mutex, &ally_prefs.lock) {
> +		ret =3D ally_set_gamepad_mode(hdev, mode_byte);
> +		if (ret < 0)
> +			return ret;
> +
> +		ally_prefs.gamepad_mode =3D mode_byte;
> +	}

[Severity: High]
Can calling ally_set_gamepad_mode() while holding ally_prefs.lock deadlock
with USB runtime PM resume?

ally_set_gamepad_mode() sends a feature report via asus_kbd_set_report(),
which calls hid_hw_power(hdev, PM_HINT_FULLON) -> usb_autopm_get_interface(=
).
When the USB device is autosuspended and a reset-resume occurs, this inverts
the lock order against hid_asus_ally_reset_resume():

CPU0                              CPU1
----                              ----
lock(&ally_prefs.lock)
                                  udev->dev status =3D RPM_RESUMING
rpm_resume(&udev->dev, 0)
  (waits for RPM_RESUMING)
                                  lock(&ally_prefs.lock)

 *** DEADLOCK ***

CPU0: gamepad_mode_store() -> ally_set_gamepad_mode() -> ...
      -> asus_kbd_set_report() -> hid_hw_power(PM_HINT_FULLON)
      -> usb_autopm_get_interface() -> rpm_resume()
CPU1: usb_runtime_resume() -> usb_resume_both() -> hid_reset_resume()
      -> asus_reset_resume() -> hid_asus_ally_reset_resume()

Both threads hang permanently in TASK_UNINTERRUPTIBLE, wedging sysfs access
and USB resume until reboot.  A single thread also self-deadlocks if
gamepad_mode_store() itself triggers usb_runtime_resume() into reset-resume.

Similarly, hid_asus_ally_init() calls ally_set_gamepad_mode() while running
inside hid_asus_ally_reset_resume(), so its hid_hw_power(PM_HINT_FULLON)
call self-deadlocks waiting on udev->dev's own RPM_RESUMING state.

Acquiring the USB autopm reference before taking ally_prefs.lock on sysfs
writes and avoiding hid_hw_power() on the reset-resume path would prevent
both deadlocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D11
