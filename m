Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133359;
	b=YCl1fGUwLORuiak+LnDXlDh/Eeapuf68kiqzhs2FZHm/iIJQArJ+BXM1ROPvg9hqdnWK
	 yO80nqR8PLzioIC/3sCFMDjliyZZRbdOunA1UrSZVBDBm57jqzIhB+3Rf4pTrbCTMSXl9
	 wiyTM76I+LQQY+P9nycVDZggNK8Xqn+kPmuzdyfw/wLJMNpCae5n5YGDked20iDxD/Eam
	 uJrKiGP99wXK9z/TJbLqZ19afKpcIxq5+qRFrt5/n3gystn+U/+nqRw/E4yID+S52RExJ
	 z4T5Kuea/pb6ZGsvnH6ix/e42wtVt1ogSjIeIF8rtPy0wtiUEuEHZ00BH2Vz38UsBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/CGSYYlxPCPCuIY9rYX/KjPl0gvIzueig5pDBIH6K+M=;
	b=oEe7AwEY99VDsadYP5Ntv4Ohi0sR0KU5rZ9oRMS618rMTKrsUsfnoHFG6732kd6s7CfX
	 XF31lrWMhjIFwKRoXEaZ8gsxu3LOayDxG953ocKMSfn8V48FmzpX0yzy6Av/1UsnhbkKd
	 eXh62Q4gTSTJtReYoanlT80V1snQbpyh/EeltRRqkRtJnemwBcDBDVOw44ysSzIdVaezx
	 NjNPkPlmpei5sAkNofQhu1F7r08Tsw0RPjOBx0aAEs3fre3Kdo5tPZc4GGC29j8ot8P2N
	 GWvbAZFq1adBNvck91VBtLtMg1AzAPCgJGUVpo9RtrkDysw4Ae8CbV84/Vcikgaplwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmND6f2g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64D3606A31A;
	Thu, 24 Dec 2026 17:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmND6f2g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA3F1F000DA;
	Thu, 24 Dec 2026 17:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798133359;
	bh=/CGSYYlxPCPCuIY9rYX/KjPl0gvIzueig5pDBIH6K+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PmND6f2g/r6G3lXkb+MbMaMT1OV9lBXRvMelCGTCbdiESHxDqwN7Mnfq6mbOwob7t
	 vyFIouOTksWl/cw4BmH9uHlxowYyg1X8007dJETX8WRe4dxGnH1SUuPC8e5bhuvKEC
	 2VdUhRiLIlYeyfel6T22y/j8timNoInMmUB8A6i6PYf+VtwppkIX9usYg3dBaPUqhp
	 aeLBPU+7yLgdANRKMnT2mPKEIRO4fuPLaZN+4otVf2OlKP6j1Qf2h8z0XXLq2GoHwf
	 8+ksRr+0K3msmwHZgIxKcHjXYgZInV9t3ND1gbFHeiEe0kVJPGaxIl849U7qL3DxG+
	 LFlBQ8qqKNRag==
Message-ID: <sashiko-outbox-287567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] Input: s6sy761 - add support for ST FTS1BA90A
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nizat Mikayilli" <nacht@dxdmail.cc>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224-b4-s6sy761-fts1ba90a-v2-5-f6aa24a08f4d@dxdmail.cc>
References: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
 <20261224-b4-s6sy761-fts1ba90a-v2-5-f6aa24a08f4d@dxdmail.cc>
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
Date: Thu, 24 Dec 2026 17:29:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: s6sy761: hardcoded 16-byte event_size for generic
  st,fts1ba90a
- [Low] Input: s6sy761: direct return of read_poll_timeout() in
  fts1ba90a_boot()
--

commit f567b39b0dbd6675800b0b7fa1670f25ce41bfc9
Author: Nizat Mikayilli <nacht@dxdmail.cc>

Input: s6sy761 - add support for ST FTS1BA90A

This commit adds support for the ST FTS1BA90A touchscreen controller to the
s6sy761 driver, including its boot reset sequence, scan mode command, and
16-byte event handling.

> diff --git a/drivers/input/touchscreen/s6sy761.c b/drivers/input/touchscr=
een/s6sy761.c
> index 57573560103f7..8e9257530414d 100644
> --- a/drivers/input/touchscreen/s6sy761.c
> +++ b/drivers/input/touchscreen/s6sy761.c

[ ... ]

> @@ -356,6 +376,31 @@ static int s6sy761_boot(struct s6sy761_data *sdata)
>  	return 0;
>  }
> =20
> +static int fts1ba90a_boot(struct s6sy761_data *sdata)
> +{
> +	static const u8 system_reset[] =3D { 0xfa, 0x20, 0x00, 0x00, 0x24, 0x81=
 };
> +	int ret;
> +
> +	/*
> +	 * Right after a cold power-on the chip does not accept the reset, so
> +	 * wait for its boot complete event. If VDD stayed on, there may be
> +	 * none, so ignore a timeout.
> +	 */
> +	read_poll_timeout(s6sy761_boot_complete, ret, !ret,
> +			  5 * USEC_PER_MSEC, 100 * USEC_PER_MSEC, false, sdata);
> +
> +	ret =3D i2c_master_send(sdata->client, system_reset,
> +			      sizeof(system_reset));
> +	if (ret !=3D sizeof(system_reset))
> +		return ret < 0 ? ret : -EIO;
> +
> +	usleep_range(10000, 11000);
> +
> +	return read_poll_timeout(s6sy761_boot_complete, ret, !ret,
> +				 20 * USEC_PER_MSEC, 3 * USEC_PER_SEC, false,
> +				 sdata);
> +}

[Severity: Low]
In input drivers, functions with multiple failure points are expected to
check the final error explicitly and return 0 on success rather than
returning read_poll_timeout() directly, as s6sy761_boot() above does.
Should this store the result in ret, check it, and end with return 0;?

[ ... ]

> @@ -612,9 +657,21 @@ static const struct s6sy761_chip_data s6sy761_chip =
=3D {
>  	.has_app_mode	=3D true,
>  };
> =20
> +static const struct s6sy761_chip_data fts1ba90a_chip =3D {
> +	.boot		=3D fts1ba90a_boot,
> +	.set_sense	=3D fts1ba90a_set_sense,
> +	.touch_function	=3D S6SY761_MASK_TOUCH | S6SY761_MASK_PALM |
> +			  S6SY761_MASK_WET,
> +	.event_size	=3D FTS1BA90A_EVENT_SIZE,
> +	.devid_cmd	=3D FTS1BA90A_DEVICE_ID,
> +	.devid_size	=3D FTS1BA90A_DEVID_SIZE,
> +	.devid_offset	=3D 2,
> +};
> +
>  #ifdef CONFIG_OF
>  static const struct of_device_id s6sy761_of_match[] =3D {
>  	{ .compatible =3D "samsung,s6sy761", .data =3D &s6sy761_chip },
> +	{ .compatible =3D "st,fts1ba90a", .data =3D &fts1ba90a_chip },
>  	{ },
>  };

[Severity: Medium]
As reported by Paul Menzel on v1 [1], is it safe to hardcode a 16-byte
event_size for the generic st,fts1ba90a compatible?

The event size belongs to the firmware rather than the chip: the Galaxy
Tab A 10.1 (SM-T510) uses the same ST FTS1BA90A controller with 8-byte
events.  With event_size fixed to 16, s6sy761_irq_handler() drains two
8-byte events per read and s6sy761_handle_events() steps by 16 bytes.

That silently drops every second queued event, which can leave touch
slots stuck.  Should the driver detect the firmware event size or
distinguish 8-byte and 16-byte variants instead of binding st,fts1ba90a
unconditionally to 16-byte reads?

[1] https://lore.kernel.org/r/482c6c50-3b02-4566-b5d6-0d87d49fc0d4@molgen.m=
pg.de

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-s6sy761=
-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc?part=3D5
