Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278783;
	b=4PYKdFv6zF4Fv/fcJ+OsYcPeg9KtHO4aEdB52sq07YoJTx4eIo8WmP0lIJ4zOmHME6dl
	 +xYYeOwMleLh0YCzkMWlTPXfPE76SpY0Jaed+REw9SVjAVJn28i78xsn+5RepbD5I14Ij
	 UQLTSm30EnnksWUnGBfE9fuTGh5zVc6HfPjQ1m2FoBnhRAHzMq7QXueEXDhSBxak4mrDe
	 Y0h/gu8szRqrqhODvVhUNThOWXqwiLGfEkpcuzLiIGeIfvd49TjZNxNHxYQHZbtDFhWpb
	 c8+NQB776jizBmHjUtE7PSOMJF+3W1tpESHttIIKy24FPukHoE/yrysSfC7OzXn85EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278783;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=yDGafZxRYqJJDmRlra7I9H1Y2Ljve/GdqTydXSgUZtM=;
	b=atdPapXay0hPn/bzBR7siiigRn9s5Qd3t9hwGRIjQWzhkR4U3/O0knhWCNEg6Dzn++dJ
	 mGTQu17pU9XmqmtVtaDE0YkAOZuM3aOJGt+NEn2FkDjiXcicQZBGhySZtz01pTxsqwRY/
	 LMrFsqWauVARHScSkShOwKhP++i3/3CJwPlD6QjMhV3LALXXr4Bjbivg8k8UE2UffXDHg
	 kEwgLWRvYWRAM1vkMNhlFwpl3el7gjRKKlXItvJjw0AJ1V3K56Ph35aKIFXqaLRwAo4sz
	 ISJJBZMZiYKtdt2lWz8K28fYkMcTXbyQ7xq7XY2pIF1RnKMrKGyEKLsbulE8Nd3Bd5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIaMdky6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB793606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 20:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIaMdky6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D41041F01564;
	Mon, 14 Dec 2026 20:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278783;
	bh=yDGafZxRYqJJDmRlra7I9H1Y2Ljve/GdqTydXSgUZtM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=TIaMdky6BdF3t+K/bFqLK5Gq7ysZPpWAMtErguNSQGZFiOvW84kn4RVK0mm0lnULH
	 xUCC4YWLslSTXk4XT4MHzipmO17cEbRQYEHg3elEdLoboGlW+pstVqL1Gp6ZSZeSP5
	 5Rqy+8knzN1p4Sw5/qiFYgGeOELRRR76qzRpD3gkC9otQUgONgHY8UbO+IS2h2staD
	 WqXk4s+JcjWe1Xj6kAH1f3z75NHa05zGJRj4rM3JDMSvjBQcFklp2kbNWuRZrrb0bN
	 nm5nV63DZF480IBqiLWu0iHFoBBnJ5ZT1n21Z8CLfHhMJC/atMLOqOBPhIOfzbbFX4
	 bMKj47Cd2ulEQ==
Date: Mon, 14 Dec 2026 21:06:20 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Sanjay Govind <sanjay.govind9@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    Rosalie Wanders <rosalie@mailbox.org>, 
    Brenton Simpson <appsforartists@google.com>, linux-input@vger.kernel.org
Subject: Re: [PATCH] HID: sony: fix DJ Hero PS3 turntable input mapping
In-Reply-To: <20261121014257.1630667-2-sanjay.govind9@gmail.com>
Message-ID: <849snqn9-79ns-q4s5-12o0-qos78632sr35@xreary.bet>
References: <20261121014257.1630667-2-sanjay.govind9@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 21 Nov 2026, Sanjay Govind wrote:

> The DJ Hero PS3 turntable mapping has several problems:
> 
>  - The cross fader and platter button vendor usages are swapped. The
>    cross fader is usage 0x2d and the platter buttons are 0x2e, so the
>    cross fader was reported on ABS_RZ and the buttons on ABS_RX.
> 
>  - The platter buttons are a bitmask in the low byte of the field at
>    byte 23, not an axis, so exposing them as ABS_RZ is not usable.
> 
>  - ps3_turntable_absmap only has entries for Z and Rz, so any other
>    Generic Desktop usage below its size (such as the unused X/Y left
>    stick) maps to ABS_X (0) and clobbers the left platter. The hat
>    switch is above the array size and gets ignored, so the d-pad is
>    lost.
> 
> Map the usages correctly, following the layout documented by the
> PlasticBand project. Report the six platter buttons as
> BTN_TRIGGER_HAPPY1-6 from a raw_event handler, let the HID core handle
> the hat switch, and ignore the unused left stick and the unused fourth
> accelerometer field.
> 
> Fixes: 7245b0017d12 ("HID: sony: add support for more instruments")
> Signed-off-by: Sanjay Govind <sanjay.govind9@gmail.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

