Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520155;
	b=ljAsZzxtCrUXX9sRLrAqkkv/IGFcBuWTBYAwRd3vRhA+zSKASToJ+i69VoLdCz05ZSBh
	 SkOsadoEOrJSC1HmBKFd8ZEFIWVGDXI6Jnr1uBPnP28iAE6xBxUH66KBim5bjj3kjnD1u
	 RYzEMgBWMDxrwcvw/rrwVKm6F7RupNZTnzHxkrd2MaA+pBFbB5HSQqof1zOTi93k/RnAB
	 gvcAA7TwzUdZh2MRAd9c440hhXnB/kor8UexFO0JV+HiHZ0PvxVUn6sbETAoN/mpbymFx
	 P4iDLGkC/ljdlqN9keOmNQum0SvGk96Z+h19yhuBZTGuDt8AxtX1uAVStn8Bziqm7Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=svAZwCbOfGHWsBDojLBczSYzFEKIk2olDdegAyoST7w=;
	b=xg44IAUwafFOE3uy+n78BIeXI3Zf3Tjk/LCp//NGc7tzwMwMjxIr0nUDSTHtlsXkDS7p
	 efW/eTWInW+epbn6V0fX/eqPjaBWURp5IIzoWVotd4XYsZhnXVySrY402TjiR4nJSk6eD
	 Nw8WHjAkAPOim+nSjvebWuyqp1DyRqnuh4CFqxo0U+jqYYzrdgp997MFRPL63KcdGkyrd
	 uTrpvO+Vjw7T51kTow8Nt9Jkk5ovlLgv4foRMUWe+svUlvMuvnG2e4V/giWEgAYEZMAjl
	 sXQGqxEoZ5IOrUjZUHGltZ/tAeKEi3zOxK+RTW0yYNZJFyf/manwLF3JDb3EN0M4SRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXIm2Uwo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BAA606A31F;
	Tue, 29 Dec 2026 04:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXIm2Uwo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1EA1F000DA;
	Tue, 29 Dec 2026 04:55:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520155;
	bh=svAZwCbOfGHWsBDojLBczSYzFEKIk2olDdegAyoST7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JXIm2Uwo6766XI8M8JPlYjoH1XVRxvyjqxSHDy9+e1Whu88/jeOqzRniogTdlEeWj
	 cQ7JoQZ3xxEEEKjmCsUP0lK9sh+cXjMbukkV9sPmsiwp1lVEtKy9lpY7bpk5NoNvI4
	 YEffZf1OicncZ8vaiGcmCl06LeJ4SRImTwH6JIiixVpRUREyZcswFNmbeSL49KZbp2
	 ya0h/K6aYBTp3FTTsZBs4Xn5oqFjOA/IKbQJ8Teu3o3a0kF1v2OYUS57ZTtFuN+7Ai
	 JL7IOr1btqZ7bcg1LBxDwOBfuMFSL0tB9bK9OpLQjyBsZAKodfM0+9SZhTO4fFeGvk
	 QH8ieyhAUTrFQ==
Message-ID: <sashiko-outbox-291156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/9] HID: hid-msi: Track queued RGB state with a
 dirty flag and sequence counter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261229044056.600035-5-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
 <20261229044056.600035-5-derekjohn.clark@gmail.com>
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
Date: Tue, 29 Dec 2026 04:55:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: hid-msi: claw_rgb_queue_fn() runs apply pass when rgb_dirty
  is false
--

commit 7b898f278abf2d2a62827c67f12f3c4c11f35d2f
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Track queued RGB state with a dirty flag and sequence counter

This commit adds a dirty flag and sequence counter to track pending RGB
updates so changes made while a write is in flight or cancelled are not
lost.  It also updates the worker, setup, resume, and registration
rollback paths to coordinate around the dirty flag.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 11a60420462a0..a339c51512fcf 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1511,6 +1533,20 @@ static void claw_rgb_queue_fn(struct work_struct *=
work)
>  	ret =3D claw_apply_rgb_state(drvdata);
>  	if (ret)
>  		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
> +
> +	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
> +	if (smp_load_acquire(&drvdata->rgb_dirty))
> +		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
> +				   msecs_to_jiffies(50));
> +}

[Severity: Low]
Should claw_rgb_queue_fn() return early when drvdata->rgb_dirty is false?

Because the RGB sysfs stores call mod_delayed_work() after releasing
frame_lock, an already-running worker pass can apply the new rgb_seq and
clear rgb_dirty before mod_delayed_work() queues a follow-up run:

CPU0 (effect_store)               CPU1 (claw_rgb_queue_fn)
lock(&frame_lock)
drvdata->rgb_effect =3D ret
claw_rgb_schedule_locked()
  rgb_seq++
  rgb_dirty =3D true
unlock(&frame_lock)
                                  claw_apply_rgb_state()
                                    seq =3D rgb_seq
                                    claw_write_rgb_state(seq)
                                      rgb_dirty =3D false
mod_delayed_work(&rgb_queue, ...)
                                  claw_rgb_queue_fn()
                                    claw_apply_rgb_state() <-- !rgb_dirty

Without an early rgb_dirty check, that second run sends duplicate frames
and an extra ROM sync to the MCU.  If that redundant write fails in
claw_write_rgb_state(), drvdata->rgb_seq =3D=3D seq still matches and sets
rgb_dirty back to true, triggering spurious retries on applied state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229044056.6000=
35-1-derekjohn.clark@gmail.com?part=3D4
