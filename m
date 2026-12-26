Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798326194;
	b=ySRt7GZ8EkzDzGzrWPMUsbHmc5kVPZsixA8L5tGAKILRItc1P62cDXEXyIl8bI5RmEAf
	 oZV5JrjIyqcAnvslvu36wB/s7Y2Vdgzp7QNTOQRh0ukS5GWUrlx5WZyIzr9EqFDWz9JBl
	 Rrd5d2h3hLjFEztRvcRsk0QHY/4VhuiBxK0be0ieCXK4tLGr0Z4M/4Y/N6eQUqCbQqsoY
	 Qj3Srr1oXFbD4Fsbnq+j1mAL8m02W+aHwG/s59E2HEYMewishHXsIqvZrkmRlahCgXNBi
	 kYJDXLbg5CDsZO/7XlFucHcVmyHwID3x+fktLz+22hElzNbbzGQuP9D7u+vL53PXf5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326194;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=sOZRs/eRhyrVShWl4H0a7mfMUYibON72QMibkTNgAY0=;
	b=P+4smBEvD5dcJ24XUCNxXrPUQN4Ck6WsIj4g63fn+I30rEvsf9aeRIOSV+H4lOQp/ufd
	 TnHMOtyzX4tW2EWS5K+T1xKMBFEpLv7qhtnW1UGLsLhRCbmpxU/qaOpvy772jKMeVPJKB
	 HXR3aAtEYtDaS4P2zU3qBSmIAWUlP3YvX6861iD4a/U6kOhMTDD3Zlws7LV2Td9kL6AzA
	 rAzJ9G+KL4dIy6H0NBVX5OctDFjiqyzvXvvSdzHvXhkb2DQPuyqgC8mDdciYqUtNv+p5P
	 dIYUpAT8nimoAl6/Rck+V/s8RJ5zRm4YzGO6kHQ0Zv5FMSxn4PFNiVHswrIK2oON1BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=o8PTMsCI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6C1606A31A;
	Sat, 26 Dec 2026 23:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=o8PTMsCI
ARC-Seal: i=1; a=rsa-sha256; t=1798326173; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=aN1YRhSsr97jXZQp8lkDlYv/nC+bCb+8vz7fLV/Udi+CxPjT7AjGyLhMwB5pl/Nsx3m5WsWiz4KmdFcD+JLMlO1ag/jIRwP9jjLIC9NxO5r+FbyymTzE6Li/dVw3ej7wKq1hjE3QgYRx5iYcpHamsPshVxTHDElQcvStVzBB9d8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798326173; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=sOZRs/eRhyrVShWl4H0a7mfMUYibON72QMibkTNgAY0=; 
	b=FfusTxVu87EaMuU5FxbA1hfNK/koEV4a1BQLX3uHVCGN8CcbpHa23f5GhzUN/rMaPjGYn0KSPaM40WdVMPSVQrWVJyeaPbUsqOLJFbfzWh17XCqP/klu2973nvqPdFbSKp+Ke0nX1SVYxtw8qwGEyLqrITw283tZAR9/QZGlmWM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=o8PTMsCIGrspeCMkrKd8Cnx4wENqN4YOM9qX4f+80RvlgA6LcOdII49mtSZzDp+KLV/6DyfyJdU1oepIIcH+McJEIw2ZXxXOisUj6MlC5JFq0JDIwL3XI4DI1j3y3sJ5qae3gurERJD+mHo06LL7rGvfwzJhBY+dDXS0RSWpjYZ7F6O1/1SB26i1e1XsfplX/8c6CMGHa6swjTRm0oNv/Xb192wjmBxH0I7qlWLmCoduz6bu59gaJaPEA/vf1VXIucF7PZ2pZQrxoZB3t6YJYmD/Ry8MVy7WsfKkVqkPagYU8yv2R/TJyfl6EnbgA9QiCE0wqVgtm5rBcXKDQYon/w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=sOZRs/eRhyrVShWl4H0a7mfMUYibON72QMibkTNgAY0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798326170159458.0826848479496;
	Sat, 26 Dec 2026 15:02:50 -0800 (PST)
Message-ID: <f07a69ff209b6e1142dc0afad9db73bae3a3660f.camel@rong.moe>
Subject: Re: On the hid-lamparray design
From: Rong Zhang <i@rong.moe>
To: Cristian Mazzotta <cmmazzo@icloud.com>
Cc: aczubak@google.com, aer@tuxedocomputers.com, bentiss@kernel.org, 
	ciro.pedrini@gmail.com, dmitry.torokhov@gmail.com, jikos@kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 rydberg@bitmath.org
In-Reply-To: <20261225203542.25146-1-cmmazzo@icloud.com>
References: <202b4e6fc00c89180490f1125e68fb838649f9f4.camel@rong.moe>
	 <20261225203542.25146-1-cmmazzo@icloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 27 Dec 2026 06:57:43 +0800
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

On Fri, 2026-12-25 at 14:35 -0600, Cristian Mazzotta wrote:
> Hello Rong,
>=20
> I hope you're having a wonderful holiday season.=C2=A0
>=20

Fun fact: Chinese people don't celebrate Christmas. But thanks for that
anyway ;-P

> I have just pushed
> my branch (multi-collection-wrapper) which has the hook and wrapper,
> which gets my keyboard and both ENE zones working!!
>=20
> Link here:
> https://github.com/BoiledEggs18/linux/tree/multi-collection-wrapper

Thanks a lot. I will review it briefly.

>=20
> I tested both zones on my ENE controller to work independently,
> unbind properly, and keep different autonomous mode states, all while
> keeping my keyboard working as expected. I also tested with KASAN and
> lockdep on.
>=20
> This took me a little longer than I would've wanted, but I noticed a
> couple of other things regarding this driver, on top of my device being
> extraordinarily quirky -- I literally found about 6 other, unrelated,
> things that can become another kernel contribution because my device is
> just odd.
>=20
> I found a bug with the autonomous mode, if someone writes a color
> through the sysfs while an hidraw program keeps the lamp in autonomous
> mode, the trigger will read none, but the hardware stays autonomous.
> After release, new colors are ignored until lamparray-autonomous and
> then none gets written.
>=20
> How should we handle that?

In the previous revision of my series, it originally called
led_sysfs_{enable,disable}() to get rid of the dilemma. I later removed
them because I don't have the time to refactor it with workqueue
deferral.

You may add it again with a proper workqueue deferral mechanism. Note
that calling led_sysfs_{enable,disable}() on multicolor LEDs depends on
https://msgid.link/20261215-leds-unregister-v3-4-aambrozewicz@nvidia.com

>=20
> Then there were also 2 small bugs I noticed that I left alone:
>  - The multi update loop uses s <=3D count, so it reads one too many
>  - And the range update limits idx_end to lamp_count instead of
>    lamp_count - 1, so it can write past the end of lamps.
>=20
> I can send fixes for both if you'd like.

Sure. Please update your branch with the fixes.

> The branch still has my heap-allocated bitmap. I know you preffered a
> smaller MAX_LAMP_COUNT, so what do you think it should be?

I am also OK with a heap-allocated bitmap if you prefer to it.

>=20
> I'd also want to work on suspend handling next, if thats fine with you.
> The lamps stay lit during s2idle, and on my laptop, that's 12.35W at
> the charger compared to the 2.84W with every zone blanked (measured on
> my older multi-zone branch). AFAIK, plugins don't have suspend/resume
> callbacks right now, so would you want those added to the plugin
> framework, or handled somewhere else?

I'd like to keep my hid-plugin series as concise as possible for the time
being (it's already a huge series!), so it will not include suspend and
resume callbacks.

However, I agreed that having these callbacks will be very helpful, so I
will find some time adding them to the plugin framework in a separate
commit and send it to you.

Thanks,
Rong

>=20
> Happy holidays,
> Cristian Mazzotta
