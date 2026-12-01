Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098797;
	b=oHmw+s+ccr4hn7spQuLqkzmZdcpMRHSfsuvd92MRn4gdE6Vmhwocz6eMpo37nmyrGKLC
	 HZSYA7RZuVsOTLgMRV6m1UdvRj5ONs/qkT8h+ROwqeINUNn5HzOgAH5SWRlx1Ss8e0Y/+
	 dyDK3hTM8YaXfiwpY/T4nNXce6eeZIf0F3qxVpj7YSl5sgigYaR5a01MHnBmmBzh80DMU
	 N2FszgHRUM5XBq22Y+G0vmqVwy72oYf29QzvRDXnuCDfZqndAvhZTNjc0C3iG4wWIUBEf
	 /3UAm8vZpm7t8XAoJH4zJWeaET5zTiUKYGJRjmvbNQHKYfrKisJ8YCW93DImLh6X2cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FmEaPyOFfqCD12iOQHuFLQeO9rm9in/xH+bBriQaANA=;
	b=BNYWDJaqPs/vW08onwUl1JJWUvcOoqX2clr/pMhCDBbIMQIbNkmLV6iYAfiiWtSeSuB6
	 dg0A7SJtHRNvGsuUmA90vxsG6Whfq4/v1lHfmJXtzTIPCFfz5WYvzA+KMMhveHc2XPlxu
	 eS6ItXjDCce9JCC/nZQhh+qrheoKM5RJDY9U/F+Y8ZxKHZWedtpsErY0qLI+Yxv7YEus/
	 X7uxgK9baUf9oyHmE2o8doAtvh1BkT42fKfOvSHwo38izgMh7QSLjTUd8Tg19bTr6BUpd
	 8Wh4tRRTKwycMADl1kA5LD6spxz6mrS8+Z9tEmFJvqo9UFObL+WPOvaAhzm9Vx4/n9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRSdO3rP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847E8606A31A;
	Tue,  1 Dec 2026 04:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRSdO3rP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229321F000C1;
	Tue,  1 Dec 2026 04:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796098797;
	bh=FmEaPyOFfqCD12iOQHuFLQeO9rm9in/xH+bBriQaANA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HRSdO3rPPKFPBSVtkaMgPEK921Q2gZ3NYAUOyOikzw1LA33U59PXW7E/+gZ7pjuvZ
	 e6eKKvXYj5hvZtnsEdu1Ux7ENgZfScEmqK3LFHC3uCrgLGFPKogDTWWsoUeP0HKxOM
	 IFxP5fzhtCZNqMIa2Zx6QCQyKbMmkzo3EsfcLjdSxom0Ge/gmox0ec8ROoL9Ivf86O
	 a7YbZeDYuW6S0jjzkfpWfKD9Q/OTTd09X/hrI0YDGV/zEYpyO5vKKwR0TqaGe+hq99
	 f71PhWLKKK1jBDX8gcpmY1tc2xYT/tC8zOpl28iUAVyr/BUC5Ofs/uBs6beOX2M5N/
	 iwTA+VQC3JFFg==
Message-ID: <sashiko-outbox-242495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 1/5] HID: spi-hid: isolate DMA transfers from
 protocol buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jizhou Tong" <fqwqf@fqwqf.xyz>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <010601a22fcdfd0b-f430ecea-23d6-4a94-a299-80778f7e80ff-000000@ap-northeast-1.amazonses.com>
References: <010601a22fcab279-8d1e3d0c-e1a6-41ab-8841-3108078d406a-000000@ap-northeast-1.amazonses.com>
 <010601a22fcdfd0b-f430ecea-23d6-4a94-a299-80778f7e80ff-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 04:19:56 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: spi-hid: field-spanning memcpy() into body in
  spi_hid_input_sync()
--

commit 6f9ca8d0befdcf83f68834411f181c202482a7d3
Author: Jizhou Tong <fqwqf@fqwqf.xyz>

HID: spi-hid: isolate DMA transfers from protocol buffers

This commit allocates a separate DMA-aligned transfer buffer for SPI TX
and RX regions and copies protocol data into and out of it instead of
passing protocol buffer pointers directly to the SPI subsystem.

Link: https://lore.kernel.org/all/sashiko-outbox-199924@kernel.org/

> diff --git a/drivers/hid/spi-hid/spi-hid-core.c b/drivers/hid/spi-hid/spi=
-hid-core.c
> index f2b21066003cb..0754ce81c585f 100644
> --- a/drivers/hid/spi-hid/spi-hid-core.c
> +++ b/drivers/hid/spi-hid/spi-hid-core.c

[ ... ]

> @@ -193,14 +194,19 @@ static void spi_hid_populate_output_header(u8 *buf,
>  static int spi_hid_input_sync(struct spi_hid *shid, void *buf, u16 lengt=
h,
>  			      bool is_header)
>  {
> +	u8 *rx =3D shid->xfer_buf + SPI_HID_RX_OFFSET;
>  	int error;
> =20
> -	shid->input_transfer[0].tx_buf =3D is_header ?
> -					 shid->read_approval_header :
> -					 shid->read_approval_body;
> +	if (length > shid->xfer_size - SPI_HID_RX_OFFSET)
> +		return -EMSGSIZE;
> +
> +	memcpy(shid->xfer_buf, is_header ? shid->read_approval_header :
> +					 shid->read_approval_body,
> +	       SPI_HID_READ_APPROVAL_LEN);
> +	shid->input_transfer[0].tx_buf =3D shid->xfer_buf;
>  	shid->input_transfer[0].len =3D SPI_HID_READ_APPROVAL_LEN;
> =20
> -	shid->input_transfer[1].rx_buf =3D buf;
> +	shid->input_transfer[1].rx_buf =3D rx;
>  	shid->input_transfer[1].len =3D length;
> =20
>  	spi_message_init_with_transfers(&shid->input_message,
> @@ -217,12 +223,17 @@ static int spi_hid_input_sync(struct spi_hid *shid,=
 void *buf, u16 length,
>  		return error;
>  	}
> =20
> +	memcpy(buf, rx, length);
>  	return 0;
>  }

[Severity: Medium]
Does this memcpy() trigger a CONFIG_FORTIFY_SOURCE field-spanning write
WARN_ONCE when reading a report body?

In struct spi_hid_input_buf, body is a 4-byte array (u8 body[4]) followed
by the flexible array content[]:

drivers/hid/spi-hid/spi-hid-core.h:
struct spi_hid_input_buf {
	u8 header[HIDSPI_INPUT_HEADER_SIZE];
	u8 body[HIDSPI_INPUT_BODY_HEADER_SIZE];
	u8 content[];
};

When spi_hid_dev_irq() calls spi_hid_input_sync(shid, shid->input->body,
header.report_length, false) and spi_hid_input_sync() is inlined,
__member_size(buf) evaluates to sizeof(shid->input->body) (4 bytes) while
header.report_length covers both the 4-byte body header and the payload in
content[], so any report with a non-empty payload trips the fortified
memcpy() check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010601a22fcab279-8d=
1e3d0c-e1a6-41ab-8841-3108078d406a-000000@ap-northeast-1.amazonses.com?part=
=3D1
