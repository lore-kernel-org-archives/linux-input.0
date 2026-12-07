Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.238.5.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667188;
	b=sBmw9Vmi/a6DolCHdAPk2CrvVPk5iCuyuuKfGUVAmwbREAVaJNF9yeBLHNzPSSbiqGfU
	 8oNkqZ3mWMnT0zpBPTppWEtvKyME49q7ceFiDZB4PcVTc3x/Ftlt4W/vrShas9nkFQbZE
	 5yXz3V/KxX/lN6KCAmYSV/ZRJ/yuVuEetrL8q7INnafHrxWiLHsYpleheDV83Uji+PPl0
	 GbHozdGdmvkHjqGSXGvASB499Sroa0td26hWaoEvMcmfgc3ZJ7Vg0NeYZxPUwx07CZY6n
	 g659KqlGUwHLtYk/b/4Z4Y+OT+wgpWXu7vI7nMl0nG3rbCvCGl5n/WXIKoaAr/O2Ccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667188;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=55BuX3JzdPB221JILCAxZNDVsOgaV4mMZ7tEkCEZ2As=;
	b=4yx6rBDF9iUm6qXH9rmAIWGhctYlM80XZPniSEqTEiPnPYnteDfHkRwGkdfSpOGd8BUI
	 2AePddSk0MUTLHVfqxOBibyi6QsSbfDaY7vxBcUCqTJ7HPOWTM9+V+neND2mrsiFYDmXb
	 /bAnAfTKtruja9e/2mJROB7HF/i+IisyelmTaZ0mczwFI48jhfzni9Qru9tnMD0sdg7gT
	 I4NzU50vynBnDgenGvYV61T9sf8/M0mKJ0C1a587O6mn6z6p3UvSuSPi/fSq1cvB9fMh1
	 afIG0KIBNJZOcBH7wCP76AgxF5IXRWaGBFIEZfnctxp0m+P1eLOCP6GmYXtCVS/An1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bitmath.se;
	spf=pass smtp.mailfrom=bitmath.se;
	dkim=pass header.d=bitmath.se header.i=@bitmath.se header.a=rsa-sha256 header.s=mail header.b=PML8Hojf;
	arc=none smtp.remote-ip=62.238.5.112
Received: from mail.bitmath.se (mail.bitmath.se [62.238.5.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626A2606A31D;
	Mon,  7 Dec 2026 18:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bitmath.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bitmath.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bitmath.se header.i=@bitmath.se header.a=rsa-sha256 header.s=mail header.b=PML8Hojf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=bitmath.se; s=mail;
	t=1796667178; bh=Qr/Oi2OZ6/GOLOE3lZniIi4Kun/3W6oXb9151+Zdvlg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=PML8HojfMx29PdlBmLePzBn1tGxvx+VdMh4v3VZzx4UvhsxZx8+O5+vJ82vLZKcf1
	 u8Jy5QElca9Pt0dXSCxVw18pK+zUDuOeEEUkaDVCcfvDli1bBGy9XOl4JLYgogrrPl
	 KLEtNXghSyXDpnSjz7X4llCicxVA9YRhEot89Tr3c0eF1A15C+JXnugCD379519Rai
	 7l4U5wXS3hLUlmCJAxAMRZjDEftG2PxlAC8gi51zGsgF3E7BDpU6yFNDNU9OMjlALa
	 8UQGgFcHN/QdTJcDnZVVgIZ3oIUwqr9qZYVMSikTO88DscsuPbfWI7KzAHmNTdOZ6e
	 pKcjZa/KwyvEg==
Received: from [192.168.19.13] (h-155-4-132-124.NA.cust.bahnhof.se [155.4.132.124])
	by mail.bitmath.se (Postfix) with ESMTPSA id 925C13E923;
	Mon,  7 Dec 2026 18:12:58 +0000 (UTC)
Message-ID: <3cc8759f-9e54-4daa-8cde-53389737370c@bitmath.se>
Date: Mon, 7 Dec 2026 19:13:09 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH 1/2] Input: mt - give a position to the nearest of several
 matching slots
To: admin@tsv-stahl-riesa.de, Henrik Rydberg <rydberg@bitmath.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Hans de Goede
 <hansg@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-upstream-input-mt-assign-slots-v1-0-00bda65d2e0b@tsv-stahl-riesa.de>
 <20261207-upstream-input-mt-assign-slots-v1-1-00bda65d2e0b@tsv-stahl-riesa.de>
Content-Language: en-US
From: Henrik Rydberg <rydberg@bitmath.se>
In-Reply-To: <20261207-upstream-input-mt-assign-slots-v1-1-00bda65d2e0b@tsv-stahl-riesa.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Patrick,

On 12/7/26 12:19 AM, Patrick Fischer via B4 Relay wrote:
> From: Patrick Fischer <admin@tsv-stahl-riesa.de>
>
> input_mt_assign_slots() reduces the distance matrix and then lets
> input_mt_set_slots() hand each position to the active slots whose
> reduced entry is negative. Since commit 73e8a8e777d8 ("Input: MT - make
> slot assignment work for overcovered solutions") a slot takes at most
> one position, but nothing stops several slots from taking the same
> position: each of them overwrites slots[j], so the position ends up in
> the last matching slot, not in the nearest one.
>
> This happens with a finite dmax as soon as one position lies within
> dmax of two active slots. With a single position the second pass of
> find_reduced_matrix() works on one-element columns and pulls every
> entry below mu to -1, so both slots match. Example with dmax = 160: a
> position 2 px from slot 0 and 111 px from slot 1 is assigned to slot 1,
> the contact in slot 0 is released and the finger appears to jump.
>
> When a position already has a slot, keep the nearer of the two. If the
> slot being checked loses, it goes on to its next matching position; a
> slot that is displaced by a nearer one gets no other position and is
> released.
>
> The wrong assignment was found by Claude Code while comparing the
> contacts of a touchscreen driver in development against its raw frames.
>
> Fixes: 73e8a8e777d8 ("Input: MT - make slot assignment work for overcovered solutions")
> Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>

I believe the assignment constraint should be guaranteed by the reduce 
matrix construction, so it is should be fixed there, rather than at the 
assignment stage. Let me see if I can reproduce the bug and come up with 
a suggestion.

Thanks,
Henrik

> ---
> Tool use: the change and this message were drafted with Claude Code
> (Anthropic) and reviewed by me.
> ---
>   drivers/input/input-mt.c | 31 +++++++++++++++++++++++++------
>   1 file changed, 25 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/input/input-mt.c b/drivers/input/input-mt.c
> index 4fe386fa86af..0a42ba921dd5 100644
> --- a/drivers/input/input-mt.c
> +++ b/drivers/input/input-mt.c
> @@ -421,8 +421,18 @@ static int input_mt_set_matrix(struct input_mt *mt,
>   	return w - mt->red;
>   }
>   
> +static int input_mt_dist2(const struct input_mt_slot *s,
> +			  const struct input_mt_pos *p)
> +{
> +	int dx = input_mt_get_value(s, ABS_MT_POSITION_X) - p->x;
> +	int dy = input_mt_get_value(s, ABS_MT_POSITION_Y) - p->y;
> +
> +	return dx * dx + dy * dy;
> +}
> +
>   static void input_mt_set_slots(struct input_mt *mt,
> -			       int *slots, int num_pos)
> +			       int *slots, const struct input_mt_pos *pos,
> +			       int num_pos)
>   {
>   	struct input_mt_slot *s;
>   	int *w = mt->red, j;
> @@ -435,10 +445,19 @@ static void input_mt_set_slots(struct input_mt *mt,
>   			continue;
>   
>   		for (j = 0; j != num_pos; j++) {
> -			if (w[j] < 0) {
> -				slots[j] = s - mt->slots;
> -				break;
> -			}
> +			if (w[j] >= 0)
> +				continue;
> +			/*
> +			 * The reduction can leave more than one active slot
> +			 * matching the same position. Give the position to the
> +			 * nearest of them; the others are released.
> +			 */
> +			if (slots[j] >= 0 &&
> +			    input_mt_dist2(&mt->slots[slots[j]], &pos[j]) <=
> +			    input_mt_dist2(s, &pos[j]))
> +				continue;
> +			slots[j] = s - mt->slots;
> +			break;
>   		}
>   
>   		w += num_pos;
> @@ -492,7 +511,7 @@ int input_mt_assign_slots(struct input_dev *dev, int *slots,
>   
>   	nrc = input_mt_set_matrix(mt, pos, num_pos, mu);
>   	find_reduced_matrix(mt->red, num_pos, nrc / num_pos, nrc, mu);
> -	input_mt_set_slots(mt, slots, num_pos);
> +	input_mt_set_slots(mt, slots, pos, num_pos);
>   
>   	return 0;
>   }
>

