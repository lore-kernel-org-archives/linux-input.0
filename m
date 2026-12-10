Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862695;
	b=aFXDv2qcrrQmOjJwP2oVtRRtkjWOregN3XU4aZbdOAbjcdD1NGGt553KX636Vl7+pPDM
	 zwVbjAVvp5uwOm4sh+iA1jxztqPOKdiUVuUam6BBejhqAS0h/cAEltHOtIoJcGdOZCrR+
	 ZSdSKhU3e3pvELe7hGrKRosvoLSd5EP1ZvXWfIf2znIqHhak3cnFSvil8T7e5BJ+oVV2u
	 LqiFs+4D4f4VR2mSjUnqYlGwX/Lwxc6vkMNjARRjl2A4xQQmQ40yLTdIMPfC98JsED2Sw
	 XSuc2bLGzhc+GEu+J51tOOR413wQF7e7w42oBNmmT/ZE03YRfecfbADMwYmi2KuUpkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IssYtUfQKW8RSOgTA6hct3tdspfDg/vHRYhS9TPwYmI=;
	b=XStrErR5D13oyelJjuEQnpFKzPldzGQ6CkKZ9ltnGxQktvH3Vyn1GqbtrnRigtJqjlzj
	 krQ4DD4h+JiWCE7DHMbrXyi2nWA8GeJUyyQi8qXEAryiiQULrL8dm97b25tlB5PfEzGCt
	 xdjFoEtr5x4QWSInNKZY0n+vO46/2dpAauHQ1CAfySlosyysFH7KZoh9KENQcH4K/4HLN
	 CLRUybDNs+U4FrIBXGGBsKg4RD/XUBuc9sT7u5iuwh05avsXeDx+BgshI81ZDZ0hNPDDK
	 uf5XwIdzvMJH1k8q6LK06ero80aNQYSoXXFOyJMA7/t/+jQCLePEa9aT3jpw1wbxCLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npvsaYCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5B5606A331;
	Thu, 10 Dec 2026 00:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npvsaYCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B441F00A10;
	Thu, 10 Dec 2026 00:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862694;
	bh=IssYtUfQKW8RSOgTA6hct3tdspfDg/vHRYhS9TPwYmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=npvsaYCy4BciIi2Lrh6ENBRlO3c1V2vanM5nhDX8TBq7+yv/h5CVM9ZTer+VY+fZI
	 N1Ka/8w7bmrJU7a6eaIRsJH44ljPG5Jxpqr0txrQ7eeLjckCzLsutfZ1BScRhSPNe3
	 NMcEmsnW0ZftGvoGOfCuiLDhhOge/jY2XyRkvS4MyeIaq1hv18cH4HanfxoVlV1zCX
	 n51RFE0myvXfYsuOw+7+P82yN9if0ewTm9UHOXELrF5Ym02kIwRUktr+dJH8hD0Tov
	 6kkHGBmX0DW8yx0tRnHUS4tnOAfjMF/G9Q5RC2wUjyPdXJSlmhB0QdPT4pysKjQ+N9
	 295HL7zJKqMzg==
Message-ID: <sashiko-outbox-259922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/9] HID: hid-msi: Add a commit attribute for MCU
 settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <a4748131653bce9a31bc999a117510d35904b8ac.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
 <a4748131653bce9a31bc999a117510d35904b8ac.1796595081.git.derekjohn.clark@gmail.com>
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
Date: Thu, 10 Dec 2026 00:31:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: hid-msi: commit attribute gated on gp_registered blocks RGB
  persistence
--

commit d4242eaa748e4cabb06fb5700be1308f16e93479
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Add a commit attribute for MCU settings

This commit adds a write-only commit sysfs attribute to trigger ROM
flushing on demand and removes the automatic flushes from the M-key,
rumble intensity, and RGB state write paths.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index d4128955e4637..48ce986a056eb 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -852,6 +852,39 @@ static ssize_t reset_store(struct device *dev, struc=
t device_attribute *attr,
>  }
>  static DEVICE_ATTR_WO(reset);
> =20
> +static ssize_t commit_store(struct device *dev, struct device_attribute =
*attr,
> +			    const char *buf, size_t count)
> +{
> +	struct hid_device *hdev =3D to_hid_device(dev);
> +	struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	bool val;
> +	int ret;
> +
> +	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
> +		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq =
context */
> +		if (!smp_load_acquire(&drvdata->gp_registered))
> +			return -ENODEV;
> +	}
> +
> +	ret =3D kstrtobool(buf, &val);
> +	if (ret)
> +		return ret;
> +
> +	if (!val)
> +		return -EINVAL;
> +
> +	flush_delayed_work(&drvdata->rgb_queue);
> +
> +	guard(mutex)(&drvdata->rom_mutex);
> +
> +	ret =3D claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL=
, 0, 0);
> +	if (ret)
> +		return ret;
> +
> +	return count;
> +}
> +static DEVICE_ATTR_WO(commit);

[Severity: Low]
Should the commit attribute be available when only RGB is registered,
rather than gated on gp_registered?

In cfg_setup_fn(), a failure reading the gamepad mode jumps to prep_rgb
so the RGB interface can still register with rgb_registered set while
gp_registered stays false.

Because dev_attr_commit is placed in claw_gamepad_attrs and
commit_store() requires gp_registered, userspace can still change RGB
settings in that state but can no longer persist them to flash now that
claw_write_rgb_state() no longer flushes to ROM.

Registering commit when either gamepad or RGB setup succeeds and gating
commit_store() on gp_registered || rgb_registered would keep RGB
persistence working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796595081.gi=
t.derekjohn.clark@gmail.com?part=3D2
