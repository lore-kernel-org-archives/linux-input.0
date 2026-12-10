Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927219;
	b=qBEQRQDtUCUkO30j1yVLUdd9pL++G+fgVDLb6A0MnYaRtAngYkE+DNsFFdP2hSnWBrfk
	 h5jgrOjUas2x77mfpKYfaIUA0dnbf5W/bTFCxdGfV6Q4ubAtBXbFZujH5f5067wvhKCp7
	 lsOHEIr88awS99CRKFx3Ldtel2e8pta7ZrOAKASM6mkzNkYDo/lHaUpuhNdTx9scEcGhN
	 DcxgpjAUBBhthsoY5KQvW1Kxw4dvEiWDoaykNzBwvtpPCjk8mRd3g2P5R80QykJ0RMtHS
	 sal1RUHVF3QpzeFUY6Gmef7HqAMKuYWb7x4ANC0pFqoPc9Xe5SUAXIo8yl+2qN51gVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ef6MMpU5WnNeJjla8Hzv/6ekm9163Ab07sODM0RRAgM=;
	b=LZRyeN/DHyd/BRTE1vjuiu/k+8xuX0WgYqiX6z9N+GU7L+pRWsIbywDqXkewhp4fGUlU
	 SJ/Edj1Cp5HElMTL4Bgh84roYgnG/AmlWt3Gt4mp5LClO0Pedy0GzlW1gNaIAC84XtXgi
	 hdWKvZVJXHrDC9Ybfpm+zRNNOLQYzk7kBH038PetFuKggFRBQp2euUTGMQJBrBNF6QJ9E
	 ilzAefLhNIjt0fU5Wbkw4LbkDIkn2rZTYPrqrFdeF2rWl7oGymDJiJemv2u4ik82kqaYP
	 NK5yJBLxOExAiwfvUf7KwqgR1OTZcaKJVxGIZzPc8hwFeEnSZ5LfI4KO5fpZ81VCExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlIG0WTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44546606A325
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlIG0WTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03C301F0092B;
	Thu, 10 Dec 2026 18:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927219;
	bh=Ef6MMpU5WnNeJjla8Hzv/6ekm9163Ab07sODM0RRAgM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LlIG0WTuMgGMBhQmAWjxhRG09VwxDkKdXpm1O5XcsOb1Rhj6QxckHKKabbEeleAbZ
	 Nr75DbP2gRzkPepv4Umlqqhy9ya/P63k/ceTMTo8MVjGirkVdl2P0KVQxqAhqVCPpZ
	 P7/YuRcmbEOSubSFHC+X8OcaJzkYA6rQOUptbG1Dg0dWpFRmrh408BDDeYnkcI/i1c
	 d7MoQcAUGjTowTHcr7G+SCAie5IMKfYv+PLPQ+WcZhgogP3y9FUMwniK4HjGN6tqOb
	 qd5d/Hn85XCgt8iKgjM0U3DsF4Vo4FkOQFZ1xivuT72YLv5aowiGY9Rt5jLWczORU1
	 QNa6RMeGxlLkQ==
Message-ID: <sashiko-outbox-261847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 15/19] HID: asus: expose XG Mobile identity and
 firmware information
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-16-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-16-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:26:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: asus: asus_kbd_get_report() drops short-read byte count for
  TLV parsing
--

commit f3974edb30de1b8368b4efeeb3b3ea5e39c39066
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: expose XG Mobile identity and firmware information

This commit queries XG Mobile firmware version and generation information at
probe time and exposes the station's identity and firmware fields as
read-only sysfs attributes on the HID device.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index f88b166e788cd..c282c4bd6aa72 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5193,6 +5202,153 @@ static bool asus_xgm_is_supported_model(const str=
uct asus_xgm_info *info)

[ ... ]

> +static int asus_xgm_tlv_str(char *dst, size_t dst_len, const u8 *buf,
> +			    size_t len, const char *tag)
> +{
> +	const u8 *p =3D buf + ASUS_XGM_RESP_PAYLOAD;
> +	const u8 *end =3D buf + len;
> +	u8 n;
> +
> +	/*
> +	 * The payload starts with a binary prefix and then the fields.
> +	 * The station pads between fields with 0xff, so the tag is sought
> +	 * at every byte rather than walked as a packed list.
> +	 */
> +	while (p + ASUS_XGM_TLV_HDR_LEN <=3D end) {
> +		if (!memcmp(p, tag, ASUS_XGM_TLV_TAG_LEN)) {
> +			n =3D p[ASUS_XGM_TLV_TAG_LEN];
> +
> +			if (n >=3D dst_len ||
> +			    end - (p + ASUS_XGM_TLV_HDR_LEN) < n)
> +				return -ENOENT;
> +
> +			memcpy(dst, p + ASUS_XGM_TLV_HDR_LEN, n);
> +			dst[n] =3D '\0';
> +			return 0;
> +		}
> +
> +		p++;
> +	}
> +
> +	return -ENOENT;
> +}

[ ... ]

> +static int asus_xgm_get_version(struct hid_device *hdev,
> +				struct asus_xgm_info *info)
> +{
> +	size_t len =3D asus_report_len(hdev, FEATURE_KBD_LED_REPORT_ID2);
> +	int ret;
> +
> +	if (!len)
> +		return -EINVAL;
> +
> +	u8 *buf __free(kfree) =3D kzalloc(len, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;
> +
> +	ret =3D asus_xgm_query(hdev, ASUS_XGM_QUERY_VERSION, buf, len);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (len <=3D ASUS_XGM_RESP_HDR_LEN ||
> +	    buf[ASUS_XGM_RESP_OPCODE] !=3D ASUS_XGM_CMD_QUERY ||
> +	    buf[ASUS_XGM_RESP_SUBCMD] !=3D ASUS_XGM_QUERY_VERSION)
> +		return -ENODEV;
> +
> +	asus_xgm_tlv_str(info->generation, sizeof(info->generation),
> +			 buf, len, ASUS_XGM_TAG_GENERATION);
> +	asus_xgm_tlv_str(info->firmware_version, sizeof(info->firmware_version),
> +			 buf, len, ASUS_XGM_TAG_FIRMWARE);
> +
> +	return 0;
> +}

[Severity: Low]
Can a short read from hid_hw_raw_request() bypass the length checks in
asus_xgm_get_version() and asus_xgm_tlv_str()?

asus_xgm_query() calls asus_kbd_get_report(), which discards the positive
byte count returned by hid_hw_raw_request() and returns 0 after copying the
full zero-padded buffer:

drivers/hid/hid-asus.c:asus_kbd_get_report() {
    ...
	ret =3D hid_hw_raw_request(hdev, report_id, dmabuf, hw_len,
				 HID_FEATURE_REPORT, HID_REQ_GET_REPORT);
	if (ret < 0)
		return ret;

	/* The device may return less than requested (short read). */
	memcpy(buf, dmabuf, min(buf_size, hw_len));

	return 0;
}

Because asus_xgm_get_version() validates and parses against the descriptor
report size len instead of the received byte count, a short read cutting off
a TLV entry mid-value passes the length check in asus_xgm_tlv_str() and
exposes a truncated firmware_version or generation string in dmesg and sysf=
s.

Returning the received byte count from asus_kbd_get_report() and
asus_xgm_query(), and using it for the header check and asus_xgm_tlv_str(),
would avoid parsing unread zero-padded tail bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D15
