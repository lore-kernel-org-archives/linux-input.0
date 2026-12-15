Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303934;
	b=uk/3ouN6ICFG9SrpQQW62GQZGXQXSthZEu9lNFOYCasuqZgJzGiGG64gq54mafhu6RcD
	 21CS4WVTEAtOxB3viiRLGr0fB3b2OuiN5S2FBLpR+4atAJYCF03leU18/KvKAlt/+v0o5
	 o4Is1tYYDynKd1ye6a5Y7zTQF/73jua2CpbgZco3mgEr+JHPyAeEkrbwkHWIKfCdgZ2cN
	 Zvt/Y8mNU/cnWPOpwV58IjQifkPlRB4EKLZCVWhtN+A7NiTKcyr8xc2h3IvqxUdeFIdh/
	 fqAnMRVgwx/XtR55rF4qW+VXOqwHtcH+SoWyQcdaBSCxAizoPr0uTmvGGFaQ+yzmRsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XS8mO4uhkaB4a81ZL2L7TCcgF32GtwJkgqKB2ll6Oz4=;
	b=0pti/XnuuTRf4p1vDDVIv7aHZizLMYE3w5XnGf/WmhT7n+4Hk/RO0Bvgol+PLBL9ttrt
	 vfbNwEsyuGHpPfalNA3VIBthyxKcCZI43nE+GWWQaPPf0ywNhZ3Et4EkyjfoUCqKvWJVo
	 1f7hob7k5zyFhpDgjPQ5m7L/kYbRZ3rA+Btmv38BtKS7zFfnlwEQ0g03dcPEmJmpcZlol
	 DUhg/rCsncPdfUeP8IKhOou0bAVKFLvqnyxC9QOOJcxok1kErLMwfDOzwIuDiKL0v02Q4
	 IcaOat+IxhcM5TVK8p433AuL6TJ8NhuIuzAymUKTN/q+J+RhAuRhSgCHBgWNKOZa56A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOfp6sai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F790606A31F
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOfp6sai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1AA51F00936;
	Tue, 15 Dec 2026 03:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303933;
	bh=XS8mO4uhkaB4a81ZL2L7TCcgF32GtwJkgqKB2ll6Oz4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eOfp6sai1XM1i6Ea72fi3vtl6lctcy7zf/d9RYxIsX5n3LKRnysKbv/r1xRDjAHMm
	 mEMCj3lfSA2FfTFuUhg5a6zNpwEXxNI/IvKBIQQ9LnNSAC3szzSZ4aU1Vv4YFtrXr5
	 87mxjIBB5s5Tw2rezQHO6KTwCHkEitE4KDXrUiPJCkMgjNew/gj5lQGGLOQX6qHl9V
	 yTGOqgd+YUOFGOzL3JfX7rNe4IBKFRHeMcW9so+HzKLzl4GOJPYD5P0LMrjQyJJ/Br
	 jqabmYW5ICzmlpCuYXj+Ylw/HAp/MRNJmGO0TgBlxuGFkgDsODWjiQrv0rzKmo6Sxo
	 ylRobVSnJx+Tw==
Message-ID: <sashiko-outbox-269883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 17/20] HID: asus: document ROG XG Mobile sysfs
 attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-18-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-18-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:05:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: asus: asus_xgm_tlv_str() skips isprint() check for sysfs
  ABI
--

commit 9c0acd81d19c38a6ce0f351b4732a0cd8bab32a0
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: document ROG XG Mobile sysfs attributes

This commit adds ABI documentation for the six read-only ASUS ROG XG
Mobile sysfs attributes under /sys/bus/hid/drivers/asus/<dev>/.

> diff --git a/Documentation/ABI/testing/sysfs-driver-hid-asus b/Documentat=
ion/ABI/testing/sysfs-driver-hid-asus
> new file mode 100644
> index 0000000000000..30e0d17d4cecc
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-hid-asus
> @@ -0,0 +1,95 @@

[ ... ]

> +What:		/sys/bus/hid/drivers/asus/<dev>/xgm_firmware_version
> +Date:		October 2026
> +Contact:	linux-input@vger.kernel.org
> +Description:
> +		Firmware version of the connected ASUS ROG XG Mobile
> +		station, as reported by the station.
> +
> +		The file is created only for a supported station, one whose
> +		model name starts with GC31, GC32 or GC33, and only while that
> +		station is bound.
> +		The read is an empty line when the version query failed or
> +		the station did not report a firmware version.
> +
> +		Access: Read only
> +		Valid values: a single line of text
> +
> +What:		/sys/bus/hid/drivers/asus/<dev>/xgm_generation
> +Date:		October 2026
> +Contact:	linux-input@vger.kernel.org
> +Description:
> +		Hardware generation of the connected ASUS ROG XG Mobile
> +		station, as reported by the station.
> +
> +		The file is created only for a supported station, one whose
> +		model name starts with GC31, GC32 or GC33, and only while that
> +		station is bound.
> +		The read is an empty line when the version query failed or
> +		the station did not report a generation.
> +
> +		Access: Read only
> +		Valid values: a single line of text

[Severity: Low]
Does the driver enforce the single-line text guarantee for
xgm_firmware_version and xgm_generation?

For the four identity attributes, asus_xgm_info_assign() replaces every
non-isprint() byte with '?'.  In contrast, asus_xgm_tlv_str() copies raw
bytes from the version response payload without sanitizing them:

drivers/hid/hid-asus.c:asus_xgm_tlv_str() {
    ...
			if (n < dst_len && end - (p + ASUS_XGM_TLV_HDR_LEN) >=3D n) {
				memcpy(dst, p + ASUS_XGM_TLV_HDR_LEN, n);
				dst[n] =3D '\0';
				return 0;
			}
    ...
}

If a station reports newlines or control characters in the payload,
xgm_firmware_version_show() and xgm_generation_show() emit multi-line or
raw control-character output via sysfs_emit(), violating the documented
ABI.

Filtering non-printable bytes with isprint() in asus_xgm_tlv_str() would
match asus_xgm_info_assign() and uphold the single-line text contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D17
