Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562020;
	b=X/weZeh+XvqA9BS57d2gURQwoxJehGNJ3RgrezzCFFzTNBFB4/EKMcLbmGgivZvQhAdq
	 /XvGGm7EaAiji8qf8Xpmg4+pS5Ig7W5klL4SvRzUht4wSY5wd3VHknW8xo/kb3UZpimLI
	 PqRzutlWT+T86znT6CcSjiSuofk3s1pEF0in9U4dl5e/bOJcqzjhX+jdCKVcp5Nd9xDld
	 EtzIt79WrN4lbjHHbYhjN8eaPgNJ0npVQp3Uut3oPeIHcOcN5SBphEa1TWP3xg8+JQOeS
	 QoEWeNJkVRJ1eFxdCZSeNQz0nt9GeK87jUQVgplF/hJP99nJJnCazFPHeCQ70onfdKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EV2TGhqKEDMsAebOVMPyLBw+w+Ez+8xwS/icdPlYqDI=;
	b=3RtZa/cRxxGyRwEVEPG4JdRC93YZurN1MrSyXgfjv0a+Rek4z3DNJ/R5XjOqi2eU6asj
	 6OMm5YFEIP8jzOuVQczEMpjJsQPIGX9ooGR+mlvs/jpaBg82UI4G8sBSFTZBTXM7cjyEh
	 +OS5SgGz284+a9BzidKAyG/SyZYM+x291g9GDzA4RmqC89Lj+0biQhL6HRklLyI62CTRP
	 f6n17bnAyuUvPBGtpek4RDrq0c88aUS/glwDUX/YyZpTIDYafvkXlNVRizmYOgExVTKZl
	 YX8LXmyz7coqB2Y0DiilDzZ8a8RQcUu/IyrK1NbTYTz6kg6kupUe+Lc57Zr4xA2L0DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGz28a11;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AF2606A682;
	Tue, 29 Dec 2026 16:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGz28a11
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107DD1F000DD;
	Tue, 29 Dec 2026 16:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562020;
	bh=EV2TGhqKEDMsAebOVMPyLBw+w+Ez+8xwS/icdPlYqDI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nGz28a11YX9jR5rOfbTXJEd637ftQR88tKp2IG35ppu/iFOQYg4GKMTEN3GBKpQlB
	 twojlqpqC4/6p3jj55HzpZKqrC1vrfePmYvzJzEsEBxXnGxGZCQODaF/UbyVM0T+m6
	 n+q1me3A+uJ/g8oouuv1yijoVi4bUGQ3C9o4imDINF3yOAckWce8WXbhehC7HggQJt
	 1ZNxGDA/UPC/FR6mHew+aDyhnnaYO4ODwIXLFvFAhQH91jvUa+3JzvvHLPlEg1fTV0
	 ja8UInk3j8En7x4q4UwHND4BfsbiYTzOu/ytGWxfB+dqG4HWAT4eeXZIuguL+prPkm
	 /ReWDJ6l5l41g==
Message-ID: <sashiko-outbox-291797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 14/55] nvmem: core: Add a way to get the device
 and the offset of a cell
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-14-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-14-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:33:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvmem: nvmem_cell_device() skips raw_len, stride, and
  word_size checks
- [Medium] nvmem: nvmem_cell_device() exposes read_only bypass via
  nvmem_device_write()
--

commit 6911992f655c487d70dafdc8392ee8e0cbf964c6
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

nvmem: core: Add a way to get the device and the offset of a cell

This commit adds nvmem_cell_device() so NVMEM cell consumers can obtain
the underlying nvmem_device along with the cell's offset and size for
partial reads and writes via nvmem_device_read() and nvmem_device_write().

> diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
> index 0da4c509ad40d..373fbb0078b97 100644
> --- a/drivers/nvmem/core.c
> +++ b/drivers/nvmem/core.c
> @@ -2283,6 +2283,37 @@ size_t nvmem_dev_size(struct nvmem_device *nvmem)
>  }
>  EXPORT_SYMBOL_GPL(nvmem_dev_size);
> =20
> +/**
> + * nvmem_cell_device() - Get the nvmem device and the location of a give=
n cell.
> + *
> + * @cell: nvmem cell.
> + * @offset: returned offset of the cell in the nvmem device.
> + * @bytes: returned size of the cell.
> + *
> + * The device can be used with nvmem_device_read() and nvmem_device_writ=
e() to
> + * access a part of the cell. The caller has to keep these accesses with=
in the
> + * cell. The device is valid until the cell is put.

[Severity: Medium]
Does directing cell consumers to nvmem_device_write() bypass
nvmem->read_only enforcement?

Unlike __nvmem_cell_entry_write(), nvmem_device_write() calls
nvmem_reg_write() without checking nvmem->read_only.  Providers such as
at24 unconditionally populate reg_write and rely on the core to block
writes when DT read-only, wp-gpios, or sysfs force_ro is active.

Calling nvmem_device_write() -> nvmem_access_chunk() on such a device
deasserts wp_gpio and writes to a read-only NVMEM.  Checking
nvmem->read_only in nvmem_device_write() would preserve the read-only
guarantee.

> + *
> + * Only cells consisting of whole bytes and not processed by the provide=
r can
> + * be accessed in this way.
> + *
> + * Return: nvmem device containing the cell or an ERR_PTR() on error.
> + */
> +struct nvmem_device *nvmem_cell_device(struct nvmem_cell *cell, unsigned=
 int *offset,
> +				       size_t *bytes)
> +{
> +	struct nvmem_cell_entry *entry =3D cell->entry;
> +
> +	if (entry->bit_offset || entry->nbits || entry->read_post_process)
> +		return ERR_PTR(-EINVAL);
> +
> +	*offset =3D entry->offset;
> +	*bytes =3D entry->bytes;
> +
> +	return entry->nvmem;
> +}

[Severity: Medium]
Should nvmem_cell_device() also reject cells with entry->raw_len !=3D
entry->bytes or providers where nvmem->stride !=3D 1 or
nvmem->word_size !=3D 1?

nvmem_device_read() and nvmem_device_write() pass offset and bytes to
the provider without enforcing stride or word_size, and consumers cannot
query those fields from the opaque nvmem_device.  When word_size > 1,
raw_len is aligned up while bytes is not, so even *bytes is unaligned.

Providers that rely on core alignment checks break on sub-word lengths:
lpc18xx_eeprom_read() loops while (bytes) subtracting 4, so any
non-multiple-of-4 length underflows size_t bytes into an unbounded
out-of-bounds access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D14
