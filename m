Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604302;
	b=y9E99b4OfL8z0wMXt0n6CppizUPADyCljV4kWOrLL1CpkASGLEH00AKWqQVgF6WgWmzB
	 xLhfY3jlmwV6omV19OV/W81al2l4BlpxmaVA4oraWp4+o2XlospUPwxReIDF7UlabbYRJ
	 cI6KwRNwnZD8J+Pw4E/O+30daKn7VeI+bxd00HMgte/tx7ne+cWr1W8G8j/pzthIb4gb3
	 3CxMzY9NLyoFHjBUfKfi/xbNLsUlMfUfIpEbVRjsjWbGcg3AD2w0HnnfKoH/W0r6vLMoO
	 ykVAyn+vKcPTPHGiRAoIPu15micWD1dfI2GGSi69ARE6UcQDtiql6Vz5OyVa9g+Q/wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7yVfb9m0o0zOrGyK/Gl4C5Aovam+YhlSqAZnzWhkrkk=;
	b=PmvrTbRDmNv5nRqmum65nwYN/jzurMQLURKJTMn34B6qxxn/982RsWpsicmEpCFNkL18
	 2NK+nqQ5IpxoB7jjwnk8Mltqlp9lsYq6WxAHh6riT8005jb+M2aZndDEdEZRJ9B44Rb21
	 4l4svVyrJTVZwqA/7jvVAxrtLyshOCWXi8RHS3b6UN4L/M51iBKMc9sIR1ubYTGBL+xY0
	 cerRWsiFN0tWy4ltCAkmAdM4CJbymcj8EeZKv1SLdDbzD9WFeQ2+FAiSbMnisgItp3dbt
	 dRsifimDk2G3PR3ZD9vYCi5h+S37+7DDUbHfT920tiOjVn5idsXecATX4j/E6BJpjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otflLXbj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC827606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otflLXbj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42CD81F000DB;
	Fri, 18 Dec 2026 14:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604302;
	bh=7yVfb9m0o0zOrGyK/Gl4C5Aovam+YhlSqAZnzWhkrkk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=otflLXbjuvJJ3UQu07WpJqbCObS2N1LF6D9urJd6NHid/OK/dyTOkapCsk81NzyLx
	 2uGIyfe4pRZz/HsXIpwwc0UGRTuYrOPqExGBUAJ8S/qU9ThOzDWHgJxpzGbCxGgrzJ
	 JI30Ka5Og/lDfwgKm+XRxv/sjNK2P7VKDVKI8VWcPftWNQY7xQNJyurktKZyyd58x6
	 TxxveubFs1Dj1YHwLUcKAErOomeKrUw5P55VZwwi3WPHcHeRfd6kPG2RcZ7ZaFWXxD
	 QYUUI4czdXybxwCvf42sUD/gzt0mBM3jaiyrQp/XNcnW1R8eG/IoqAgp7AvQkS8o/X
	 pUZZl1FxAUd0w==
Message-ID: <sashiko-outbox-277939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 16/20] HID: asus: expose XG Mobile identity and
 firmware information
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-17-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-17-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:31:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: asus: asus_xgm_get_version() ignores asus_xgm_tlv_str()
  errors
- [Low] HID: asus: asus_xgm_tlv_str() prefix scan, empty TLV, and
  isprint() issues
--

commit 91ad261becfff72ba9d8d748def1054fa4f4a96b
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: expose XG Mobile identity and firmware information

This commit queries XG Mobile firmware version and generation via the
0xCE 0x03 command and exposes the station identity and version fields as
read-only sysfs attributes on the HID device.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index d90b5fe914388..bbb4a0ded500e 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5458,6 +5467,160 @@ static bool asus_xgm_is_supported_model(const str=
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
> +	 * at every byte rather than walked as a packed list. A match whose
> +	 * length is invalid (e.g. inside the binary prefix) is skipped, not
> +	 * treated as the field being absent.
> +	 */
> +	while (end - p >=3D ASUS_XGM_TLV_HDR_LEN) {
> +		if (!memcmp(p, tag, ASUS_XGM_TLV_TAG_LEN)) {
> +			n =3D p[ASUS_XGM_TLV_TAG_LEN];
> +
> +			if (n < dst_len && end - (p + ASUS_XGM_TLV_HDR_LEN) >=3D n) {
> +				/* Same single-line guarantee as asus_xgm_info_assign(). */
> +				for (u8 i =3D 0; i < n; i++)
> +					dst[i] =3D isprint(p[ASUS_XGM_TLV_HDR_LEN + i]) ?
> +						 p[ASUS_XGM_TLV_HDR_LEN + i] : '?';
> +				dst[n] =3D '\0';
> +				return 0;
> +			}
> +		}
> +
> +		p++;
> +	}
> +
> +	return -ENOENT;
> +}

[Severity: Low]
Should asus_xgm_tlv_str() skip the 8-byte binary prefix and require n > 0?

Scanning from buf + ASUS_XGM_RESP_PAYLOAD without rejecting n =3D=3D 0 means
a coincidental GEN or VER match inside the binary prefix followed by a
byte below dst_len (such as 0x00) stops the search early and returns an
empty string or binary bytes instead of the real TLV field.

Also, kernel isprint() without isascii() accepts non-ASCII bytes
0xa0..0xff, including the 0xff padding used between fields, so those
bytes pass through to sysfs and kernel logs instead of being replaced
with '?'.

[ ... ]

> +static int asus_xgm_get_version(struct hid_device *hdev,
> +				struct asus_xgm_info *info)
> +{

[ ... ]

> +	if (len <=3D ASUS_XGM_RESP_HDR_LEN ||
> +	    buf[ASUS_XGM_RESP_REPORT_ID] !=3D FEATURE_KBD_LED_REPORT_ID2 ||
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
Should asus_xgm_get_version() check the return values of
asus_xgm_tlv_str()?

Both calls discard -ENOENT and return 0 even when the response is
truncated or neither GEN nor VER is found.  asus_xgm_init() only warns
when ret < 0, so a malformed or truncated version response takes the
success path and logs blank firmware and generation strings with
hid_info().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D16
