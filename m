Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960658;
	b=2Y3pqkaafWH3krU3VPZMoaFKh5VwiJS9AU5Zrvhdf07gUQZhnbPrRWauYmUmnMtN6bgI
	 DFvETT3fpsT0i9gb5MHeUF5ORobD5SxXYRSsli125KBuAvplNlnPgNqlNV6OCmP2ZWfVr
	 GoeI7DMfDGifYEXLYnBCyMAaWIZtxD2+7Hm+mKL8mWebPVia76RDahyC7cLH5j/vToS1n
	 DPK3/JzHxCNTj7cu3f1B5OYLQ7alsBd3HKJ0wTRl6eHue+jD7G3cUb9tH6/i7BrMj1oMK
	 RwuHpT7rydyr+qyUPyEAKlBvspg+wqj+9yDI00LYbtvdixo2bxWFg0HtzBR2dgNUywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960658;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=l3vBaY5nzUhpGbMudBzjlL4AgZglpnBCgZi5fXMH6C4=;
	b=cXxSzIsQCTsJ3pR3YKSxqoBNlzvIuK/jXEOuAR0+gVp20Flly4cf1TzIGN74ANCX17sK
	 jOUWSWeo5o/l8QhPrwXuRepBNySn8xjSse1y5oin13VWFe4IQq2YksFO+a2lt1P7tLcjT
	 pXQk/NtpqBAs2A2y/IRkliGjEHZRuEUOX97kLEdKhyhCTd2DQZyorQRHTiJI5khGg4Okq
	 7ijtSv5SHNdr7a1yweSiX49Z11osxM6ExFou5jhQEp0CRJbtCIxLnken/pATq0M0njHaL
	 4CVF5eGGJmdJkX7rfmUzbZVw7e25qLKfOpjfwlmGm4hGOw4vwC+/dtnPaUYW5roXOpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrtC03r2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7FC606A31A;
	Tue, 22 Dec 2026 17:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrtC03r2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1199D1F000DA;
	Tue, 22 Dec 2026 17:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960658;
	bh=l3vBaY5nzUhpGbMudBzjlL4AgZglpnBCgZi5fXMH6C4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PrtC03r2kcXJfiJKLIQcgbS7fzAiVxqbDYjbcUQ/zKBMs7pCkdOOc0JdRF9WoAt+E
	 QXwIWyWwvUhm1w7+89e/moe3Jlm+zXNruq/P+XAxWstrbu9kPaEnESroJPxlnxo2hp
	 QfBjVPTFa0kpuS3EksF5BSBer4i8UVrz2/UHNfvYFmoPeZ5UT87dTY1iVV+gXCDaZU
	 MvGV5y1U+yqf9WoEGmBE+D9MA35xQlpO8DanGN7m+42vzzy//QqyDZPeBTlH1b6IjJ
	 EZ4NTrfMQpUDh47c6B+geGqXJ0oYQkaafB2s0ZqLiH+cdcH+HahrnN4szGZPnh7gtn
	 /UjQTe2CFV0+g==
Date: Tue, 22 Dec 2026 17:30:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ignacio Gallegos =?UTF-8?B?U8OhbmNoZXo=?= <igallaecus@gmail.com>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jiri Kosina
 <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that
 don't fit in the field
Message-ID: <20261222173048.5572cd6d@jic23-hlaptop>
In-Reply-To: <20261222094123.30757-2-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
	<20261222094123.30757-2-igallaecus@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026 10:41:21 +0100
Ignacio Gallegos S=C3=A1nchez <igallaecus@gmail.com> wrote:

> When a value is too large for an unsigned field, hid-core logs a warning
> and sends the low bits. For signed fields hid_set_field() returns an error
> instead.

Any idea why they are treated differently by hid_set_field()?


>=20
> Every value that the sensor drivers write goes through
> sensor_hub_set_feature(), so this affects the report interval, the
> sensitivity, the report latency and the custom sensors. For example,
> writing a sensitivity of 70000 to a 16-bit field sets it to 4464 and
> returns success. If the low bits are 0, the sensor gets a 0, which selects
> the default in the case of the report interval.
>=20
> Return an error for unsigned fields too. The check only looks at the size
> of the field and not at its logical range, because there are sensors that
> adjust values out of that range themselves.
>=20
> Signed-off-by: Ignacio Gallegos S=C3=A1nchez <igallaecus@gmail.com>
> ---
>  drivers/hid/hid-sensor-hub.c | 19 +++++++++++++++----
>  1 file changed, 15 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
> index 81c8e72..8ec0ba1 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -187,6 +187,17 @@ int sensor_hub_remove_callback(struct hid_sensor_hub=
_device *hsdev,
>  }
>  EXPORT_SYMBOL_GPL(sensor_hub_remove_callback);
> =20
> +static int sensor_hub_set_field(struct hid_field *field, unsigned int of=
fset,
> +				__s32 value)
> +{
> +	/* hid-core rejects these for signed fields, but truncates the others */
> +	if (field->logical_minimum >=3D 0 && field->report_size < 32 &&
> +	    (u32)value >=3D BIT(field->report_size))
> +		return -EINVAL;
> +
> +	return hid_set_field(field, offset, (__force __s32)cpu_to_le32(value));
> +}
> +
>  int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 repo=
rt_id,
>  			   u32 field_index, int buffer_size, void *buffer)
>  {
> @@ -209,8 +220,8 @@ int sensor_hub_set_feature(struct hid_sensor_hub_devi=
ce *hsdev, u32 report_id,
>  	buffer_size =3D buffer_size / sizeof(__s32);
>  	if (buffer_size) {
>  		for (i =3D 0; i < buffer_size; ++i) {
> -			ret =3D hid_set_field(report->field[field_index], i,
> -					    (__force __s32)cpu_to_le32(*buf32));
> +			ret =3D sensor_hub_set_field(report->field[field_index],
> +						   i, *buf32);
>  			if (ret)
>  				goto done_proc;
> =20
> @@ -220,8 +231,8 @@ int sensor_hub_set_feature(struct hid_sensor_hub_devi=
ce *hsdev, u32 report_id,
>  	if (remaining_bytes) {
>  		value =3D 0;
>  		memcpy(&value, (u8 *)buf32, remaining_bytes);
> -		ret =3D hid_set_field(report->field[field_index], i,
> -				    (__force __s32)cpu_to_le32(value));
> +		ret =3D sensor_hub_set_field(report->field[field_index], i,
> +					   value);
>  		if (ret)
>  			goto done_proc;
>  	}

