Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959252;
	b=c13NYyp4unxeD2JrBXoFQzWQs4OpMGjeerJZaJYhYMM5lhtNfEnItS4GxWml+YSSULwS
	 Wmg6OMhmwhi2tqboaDC5qhu3aZOEsXAx+hN0ESWfESMf2ZQTugwj5fIGB4jWwWZZ242Xc
	 PZcByrNJ5U5nHfM3ziXnwkssQxeFibLDgR1GX/GQkyWqKd6/8Kb4ih9tUjSfGXhD828pb
	 NPzSY8AHRZdXL9vpPOeG1m4JqAa/fYsmYa2Akb3Q0Sz03g1Dl+YPZQGo56lOOk1GEOv3N
	 eLku2P7EFzd9R1Luvx0kuAogvsgC16Pkk/Rv25BtjYCqssPhfZozNb556m6uItbobwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zz17I2DWCVLIq+A83L3T7RIZRqXuMLBL6kKlnkHGoLk=;
	b=XrAZRis0PO2qpf4t/bn597DrxBqRJJ2vSStI6odZQDPSLZlgDtl0xW7eJ+oRGf5ztIvr
	 U9qOy6JCGtscYJkikS07JpTuRjRz+gq2dSGrq5R0fkXlboc3nLzPXYV7jXg8GQzyRIOmH
	 cXDU5VKgva6U4e+QMkvqKRE6RZ7E7jdBeyT+RYMSBNuCi0IR3w/TcsBJEe8iynUG7qPrE
	 qKMIMjuWTNVcV0o2bd0ZuFDAR8VVWJjsU48mrIIuZAlRdBtDOQZzwf7ZA2Se3SYhWUjVv
	 voNJyNKe+vRzBS50LWfUQvPw1yjWgjBNeR3qBYPBRedqy5oVKSwKpnGinRUrwzpYBhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEWIjK2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0583D606A31A;
	Fri, 11 Dec 2026 03:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEWIjK2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691CF1F0093B;
	Fri, 11 Dec 2026 03:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959251;
	bh=zz17I2DWCVLIq+A83L3T7RIZRqXuMLBL6kKlnkHGoLk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EEWIjK2mURTu/wolV0eFgjqCyILEGBGZs/jtX/8n+joCkUPb2STzzFnojbOLDpqOp
	 HWmO8pVjpmqeNnUVqefTxwCGIVXsI4XiAw9WHvgqVaPSS0NnraiQDCebmYji1vr07d
	 bULxjkm1WbBQyvIMja+KDd2kB7ksG5xuITbPYJWWnmh7N85j0JPRB32HG6bBe72tFH
	 plKMxy83cuVoSassb8wa6w8ooXurTqv/kNUCi1p8BvXxAyKZSohX02A1Cm9w0AXZ/D
	 NwhVbiULFXBI8D5y2HIhTa0gdb4tGMJTz5qkybi3MdoqyuZhzRL0eroUCdcLZOzj9i
	 v7ffmnrFzMaTA==
Message-ID: <sashiko-outbox-262470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] HID: hid-msi: Add a commit attribute for MCU
 settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211030844.1379480-3-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
 <20261211030844.1379480-3-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 03:20:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: hid-msi: commit attribute gated on gp_registered blocks RGB
  persistence
--

commit 41afb8feaae02e4b8955a429a488ced80e444936
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Add a commit attribute for MCU settings

This commit adds a write-only commit sysfs attribute that issues
CLAW_COMMAND_TYPE_SYNC_TO_ROM on demand and removes the implicit ROM sync
calls from the M-key, rumble, and RGB write paths.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 0ba15201b702c..b0fb99e40b582 100644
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
[ ... ]
> @@ -1218,6 +1228,7 @@ static struct attribute *claw_gamepad_attrs[] =3D {
>  	&dev_attr_mkeys_function.attr,
>  	&dev_attr_mkeys_function_index.attr,
>  	&dev_attr_reset.attr,
> +	&dev_attr_commit.attr,
>  	&dev_attr_rumble_intensity_left.attr,
>  	&dev_attr_rumble_intensity_right.attr,
>  	&dev_attr_rumble_intensity_range.attr,

[Severity: Low]
Does gating commit_store() on gp_registered and placing dev_attr_commit in
claw_gamepad_attrs prevent RGB settings from being persisted when gamepad
initialization fails?

In cfg_setup_fn(), a failed CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE still jumps
to prep_rgb, leaving rgb_registered true while gp_registered stays false.
Because claw_write_rgb_state() no longer calls CLAW_COMMAND_TYPE_SYNC_TO_RO=
M,
userspace can update RGB state in MCU RAM with no commit attribute to save =
it.

Allowing commit_store() when either gp_registered or rgb_registered is set
and exposing dev_attr_commit independently of claw_gamepad_attr_group would
let RGB changes be persisted on that path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030844.1379=
480-1-derekjohn.clark@gmail.com?part=3D2
