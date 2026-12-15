Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358227;
	b=Aihy6TNWcND28vYHU0+LXjApAWei4yUqIPwIDXJ5g4uhRHh74L1wkOpR33sflo2dg3jI
	 4MJ5T3l+ygDyzr67u90PYG5XhUpOh342AiGNvNfFG0mR1EYDJd8NsPdLjnPvHp1uRtnqm
	 xC4doYBGjVkSCuRmqKurDv98lh2rb4Jjl1g+L9a4qFafRFr+vOVbdGIdgZ7qQ3DjpiaZ5
	 DpFdO4AlOzaLO679PhpUQOQom82ygc8PInNXCStqPpozIC1+F+Y3yDQZwsOezcYiR8QhF
	 bjvc40Dlbx3OuQbomb9NER4v6Rb3LiygUvztS3cdeQQh3dlm+7Lni7AeDSu2QXTB1Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358227;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=PmC+2cyqH7w3S7N2N5GAcKHS0Hhg6IsexQlI9zMmbGE=;
	b=GFQA6ByldeNzzxeec4ke0ELUrBLrLOAJ/q+CQMZfAY+Aih8THx5hcfbfeulJ4c9TfsHL
	 AJdK1yAkY9S3BaVWEbnQA8JY3Zct4bPtD9YwZdTz9kqto50JqLUUyHSHkgPsc0nGxPTtW
	 cM7Y1GpqBgitDchSA4vwS1IzxIkU3tIqHktctN1Wa93YNz4NWG9KvhKmw/8IT5xMtJ6eP
	 njM8iTVYFi3UsBFMm1xk3inpW7Ad2hCPQ3+XADdwDYCMGNaIAicw8fKtUKWXCT2qwApE3
	 Qs2DMH21FabEZJcNZ3q06wlZF3QvSCsZKZMmUHwim+n6bdZ9vW/3OEwR2e+xqsAFZsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=cXNiGcsS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7D4606A31D;
	Tue, 15 Dec 2026 18:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=cXNiGcsS
ARC-Seal: i=1; a=rsa-sha256; t=1797358201; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CQa6oHR1GsywmFX09gWK6KIH7ta+og1Iqgj9g5Hkvi7MhW4hG2bzwt9Cb3iHlGCeQ3bizFGfp6PR/549i6pueU8ppV1seuaBgSkryX4cPX6scNuiWp+KmfkReBZ+G7T0WOGJOVpVCOnD2NuDkpR5MDNq/BYQmig+ncqWnhH8Lk8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797358201; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=PmC+2cyqH7w3S7N2N5GAcKHS0Hhg6IsexQlI9zMmbGE=; 
	b=O8nnuYvK+IesuZoo+weUbQXS960C9nXLt/ZtdwOI/WTm9Pf9Xg558wdWs1OOJsfaJCjbVApFYa1rnnuoe9wjQt2wRppxZIjnavJKR1k04c6y60OVYsVJIOajOC5A12XthpjmCcInJ9BQlY0l02H3J6IlUhm5ngYkUVPnpvS9VHY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=cXNiGcsStaTb7dHvxpMcBUNyTXcg3QHianAH90UR3gJ/GGs6WHjukf0dzFyWwj5xHHOo8o5R3LEegPbvJW1RxQgQO6O4g79k89gx4w447E8PRyZKiJAUeBV3979nbhKNOXBUesBUwCGv2pCEccocUtrmLmPqS+hhOICEYXIJ3FbLUghq7ndrx8/zqowG5J64tZNqt1yZS9guftp6XIK9iqr0TojBtgEGOECBWlRUEw9oDb8bbyov4GcilYD9eTQCbgFFZpYCY9/cbI47ht2x/EoeOOdx9E3ph7vLvBH6cDiZC4gzDdNJ8mVTt7yj3ImT+MdTs/KcpJ70yxmIjMXPqA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=PmC+2cyqH7w3S7N2N5GAcKHS0Hhg6IsexQlI9zMmbGE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797358198868670.7463167829444;
	Tue, 15 Dec 2026 10:09:58 -0800 (PST)
Message-ID: <e2b475b209db1673d51da3b86b249443ff6a7684.camel@rong.moe>
Subject: Re: On the hid-lamparray design
From: Rong Zhang <i@rong.moe>
To: Cristian Mazzotta <cmmazzo@icloud.com>
Cc: aczubak@google.com, aer@tuxedocomputers.com, bentiss@kernel.org, 
	ciro.pedrini@gmail.com, dmitry.torokhov@gmail.com, jikos@kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 rydberg@bitmath.org
In-Reply-To: <20261215170123.35860-1-cmmazzo@icloud.com>
References: <071db323b22febc8f47119dca345a8400e1d2ddd.camel@rong.moe>
	 <20261215170123.35860-1-cmmazzo@icloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 02:04:52 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Cristian,

Thanks for testing it.

On Tue, 2026-12-15 at 11:01 -0600, Cristian Mazzotta wrote:
> Hi Rong,
>=20
> On Mon, 14 Dec 2026 03:20:46 +0800, Rong Zhang wrote:
> > It's not a big deal, as we can extend IS_INPUT_APPLICATION() ;-)
>=20
> Thanks for publishing the branch. I tested it on my PT14-52T, and I
> got the keyboard to work after two small fixes, but the ENE controller
> still doesn't come up, even with IS_INPUT_APPLICATION() extended. The
> fixes are here if you want to squash them in:
> https://github.com/BoiledEggs18/linux/commits/lamparray-pt14-fixes
>=20
> The keyboard was failing with "Invalid Lamp Count: 0". This is because
> usbhid rounds GET_REPORT's wLength to the max packet size (23 -> 64),
> and firmware stalls on anything that isn't the exact size.=C2=A0
>=20

Ouch, that hurts! The device is quirky.

Actually I am thinking about introducing a generic helper for
GET_REPORT() in my hid-plugin series, see
https://msgid.link/67d8f436a393757c594ffebd82f9cfbc33ebbb60.camel@rong.moe

> It happens
> in hidraw too; HIDIOCGFEATURE works with a 23-byte buffer and gets
> EPIPE with 64. So the first commit reads the attribute reports with
> hid_hw_raw_request() instead, which replaces the hid_device_io_start()/
> stop() pair. After that, all 81 lamps show up and work. The second
> commit just moves the collected_lamps bitmap off the stack since it
> was tripping -Wframe-larger-than at ~8 KiB.

In the last minute I decided to increase the limit to U16_MAX. Perhaps
it's a horrible decision...

I really don't want to unnecessarily introduce a temporary slab
allocation. I'd prefer to reduce MAX_LAMP_COUNT and initialize
collected_lamps with `=3D {}'.

>=20
> For the ENE controller, I added HID_LAI_LAMP_ARRAY to
> IS_INPUT_APPLICATION() and binded it again. It gets further, but the
> device has no input or oupt reports, so hidinput_connect() ends up with
> no inputs, unwinds through hidinput_disconnect(),=C2=A0
>=20

That's indeed a legit reason not to use hid-input.

> and the LampArray gets
> torn down right after it registers:
>=20
>     lamparray1: Lamp Array Attributes: count=3D1, kind=3D5
>     lamparray1: Lamp #0 Attributes: r=3D255, g=3D255, b=3D255, i=3D255, p=
rogrammable=3D1
>     lamparray1: Array Control: autonomous=3D1
>     lamparray1: MCLED classdev #0 registered
>     leds lamparray1-scene:rgb:lamp0: Setting an LED's brightness failed (=
-19)
>     lamparray1: Array Control: autonomous=3D1
>     hidraw7: I2C HID v1.00 Device [ENEK5130:00 0CF2:5130] on i2c-ENEK5130=
:00
>=20
> Since LampArray is feature-only, what do you think about hooking it
> from hid_connect()/hid_disconnect() in hid-core instead of from
> hid-input? I can help write it if it sounds reasonable.
>=20
> Another thing I noticed with the device:
>=20
> It has two LampArray collections (report IDs 1-6 and 7-12),=C2=A0
>=20

What? This is really quirky and weird.

> and the
> second one gets dropped with 58 "Ignoring duplicated report" warnings
> (one per usage, printed in decimal).=C2=A0How do you want to handle more
> than one array per device?=C2=A0
>=20

What I can think of now:

- We should be able to distinguish reports from multiple applications of
the same usage ID by scanning and matching hid_device.collection[] and
hid_report.field[].usage.collection_index.

- We need a wrapper between {hid_device,hid-plugin} and per-application
hid-lamparray devices.

> Multi-zone keyboards will hit the same thing.

I supposed any devices, even multi-zone ones, shouldn't have taken this
approach anyway, but perhaps they just overfit the Windows driver and
utilize the hack to display the device as multiple dynamic lighting
devices, sigh...=20

>=20
> I also noticed a few things in the snoop path while reading it that
> I haven't tested yet: the range update clamps idx_end to lamp_count
> instead of lamp_count - 1, the snoop path uses the multi/range/control
> reports without checking they exist, and the array control error message
> says "Range Update". There's also no suspend handling yet.=C2=A0
>=20

Because these changes were written quite casually (that's also why some
commit messages are empty).

I finished the original implementation several months ago, but later I
redesigned many things. I just couldn't find enough time to seriously
polish them ;)

> I'll send
> fixes for those once I've actually tested them.

Thanks a lot. If you are interested in working on this together I will
happily add your Co-developed-by wherever your contributions are
significant.

Thanks,
Rong

>=20
> Thanks,
> Cristian Mazzotta
