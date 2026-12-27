Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344563;
	b=2G0ht3ys7Ho3L2ghWfK1PilG6M1Ywz2D7aN7hUqKvQRZLW/7A93oO8YhdN49er1HNBZ1
	 hZE9HEy5vN2mDHAFELJ8DWrFiSKi+yn4tOAXeP12Sp2z4oE+MCGW+ej3nzTBrqZEGRiPo
	 8UTYi7K0r1UgVP9yrQiL0rGswGYWvcUjffgFMjvuhnSZF8Rbvic/DedL+Td5Bsx7VuxAP
	 OCzl3RQ9XcJ6+tYfN0qY5iJu6bSs0aHcHVX+J5leTPlTY1WgKoeawGKlY5lcAJ8vknRfn
	 n1YAZHCZrlYVdUvQBCBQySZXDJut5tNSWKeKa6qHQ+5WxYauaM7UQq3TNlO6+ybCwPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e3UrUU97S1gf0Ujo4cHPBuYMZGA3COZS7y5nMhsd4J4=;
	b=LQ/IpCFwhN8JxYs7/zhqZ3/l2Cj+jRaeeqYBvhCu3WZMY1UQ2rVNqG7Sl7XYAiBtCLg+
	 W1/75aeMxnj83TNgUG6Fhja47Wijm66fOZP6ValPT3mPjTxv0GLJiGxppTMyIOe6gkbVV
	 woNfz0HRI2wMqNa0ajlSYuTfU78s4MXB94KtX4UVwn9CNkwjwYcJxEQd0Q2u6v/0IfUYg
	 PiAAzNCTdUzEDxfX8I8K7t+kIzH39EuQ5yeeUsDHWxGJ37vIjo0ijL1Pt5YZ4T/aKGnR5
	 PM1J13pPlCdsjMayEmgm/L4i8oKXoztIvD1SU7bEiG3g95LiUpC45KvrnkfXMVC7GcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrvHMafo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528A9606A33A;
	Sun, 27 Dec 2026 04:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrvHMafo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875D21F000DA;
	Sun, 27 Dec 2026 04:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344563;
	bh=e3UrUU97S1gf0Ujo4cHPBuYMZGA3COZS7y5nMhsd4J4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrvHMafosQXxq1JzFhV9csmnsAY1yBLxGcQ3nTaPz5L+hbQAu7UrUsrsXYyiysuE8
	 fgVyMjJm94wWkEwcvAQ0PUZFGf0/OQRMltACQzl4nJgJ2d9ZDkD8pHeizH5j5QZauz
	 GcjJJb9KhA5tgsHaqId2JLs0oOCuA5rud8oNtoXXDP0F4qeBwwsWqi2XMH5cEGQpOS
	 s+AbsLsL07YNlLQhzN0OhMAYF6kFPi1R9QPDsXPiLGMklwyuv9NfocVBNhuU9jk6qF
	 EyemYuzjrVlk633hb30qLu8avMtjtQh+i95VzuZXbHHbBAEDa7Zudfxy5DWWwl5pmX
	 z51+Gk8KIJTug==
Message-ID: <sashiko-outbox-289364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 09/48] nvmem: core: Add a way to get the device and
 the offset of a cell
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-9-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-9-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:09:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvmem: nvmem_cell_device() bypasses cell bounds, semantics,
  and refcounting
- [Low] nvmem: !CONFIG_NVMEM nvmem_cell_device() stub breaks return
  contract
--

commit 18cbad356c2dfc3ae0d146185896aef08993b37c
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

nvmem: core: Add a way to get the device and the offset of a cell

This commit adds nvmem_cell_device() to return the underlying nvmem_device
and byte offset for a given nvmem_cell, along with a !CONFIG_NVMEM stub.

> diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
> index 0da4c509ad40d..acd7dcf0e5c34 100644
> --- a/drivers/nvmem/core.c
> +++ b/drivers/nvmem/core.c
> @@ -2283,6 +2283,25 @@ size_t nvmem_dev_size(struct nvmem_device *nvmem)
>  }
>  EXPORT_SYMBOL_GPL(nvmem_dev_size);
> =20
> +/**
> + * nvmem_cell_device() - Get the nvmem device and the location of a give=
n cell.
> + *
> + * @cell: nvmem cell.
> + * @offset: returned offset of the cell in the nvmem device.
> + *
> + * The device can be used with nvmem_device_read() and nvmem_device_writ=
e() to
> + * access a part of the cell. It is valid until the cell is put.
> + *
> + * Return: nvmem device containing the cell.
> + */
> +struct nvmem_device *nvmem_cell_device(struct nvmem_cell *cell, unsigned=
 int *offset)
> +{
> +	*offset =3D cell->entry->offset;
> +
> +	return cell->entry->nvmem;
> +}
> +EXPORT_SYMBOL_GPL(nvmem_cell_device);

[Severity: Medium]
Does returning the raw nvmem_device and cell->entry->offset bypass cell
bounds, cell semantics, and refcounting?

nvmem_cell_device() does not report the cell size, and nvmem_device_read()
and nvmem_device_write() only check against nvmem->size, so a consumer can
read or overwrite outside its cell.  Direct nvmem_device_write() calls also
bypass the read_only and alignment checks enforced by cell writes.

Providers like qfprom (qfprom_fixup_dt_cell_info()) round cell->offset down
to a 4-byte boundary and move the remainder into bit_offset, making
cell->entry->offset wrong as a raw byte offset.  Cells with
read_post_process hooks also forbid writes, which raw device writes bypass.

All other consumer APIs returning struct nvmem_device * (such as
nvmem_device_get() and nvmem_device_find()) return a reference-counted
handle released via nvmem_device_put().  Returning a borrowed pointer valid
only until nvmem_cell_put() risks a refcount underflow or use-after-free.

Adding bounded partial read/write helpers on struct nvmem_cell taking a
cell-relative offset and length would keep bounds, read_only, alignment,
bitfield/post-process checks, and refcounting inside drivers/nvmem/core.c.

> diff --git a/include/linux/nvmem-consumer.h b/include/linux/nvmem-consume=
r.h
> index 5315bd862f5f3..c4d3d737823dc 100644
> --- a/include/linux/nvmem-consumer.h
> +++ b/include/linux/nvmem-consumer.h

[ ... ]

> @@ -129,6 +130,12 @@ static inline int nvmem_cell_write(struct nvmem_cell=
 *cell,
>  	return -EOPNOTSUPP;
>  }
> =20
> +static inline struct nvmem_device *nvmem_cell_device(struct nvmem_cell *=
cell,
> +						     unsigned int *offset)
> +{
> +	return ERR_PTR(-EOPNOTSUPP);
> +}

[Severity: Low]
Should this !CONFIG_NVMEM stub match the documented nvmem_cell_device()
return contract and initialize *offset?

The CONFIG_NVMEM implementation and its kernel-doc describe an infallible
getter that always sets *offset and never returns ERR_PTR().  Callers
written to that contract will not check IS_ERR() and can hit -Wuninitialized
warnings or read uninitialized stack memory for offset when CONFIG_NVMEM=3D=
n.

Other non-ERR_PTR getters in this header (nvmem_dev_name() and
nvmem_device_find()) return NULL under !CONFIG_NVMEM.  Either initialize
*offset =3D 0 and return NULL in this stub, or validate cells and document
ERR_PTR() returns in the CONFIG_NVMEM implementation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D9
