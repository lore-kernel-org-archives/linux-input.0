Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858348;
	b=OMA/TUXjO0Lq2zgM+rbjd91cWyUMkUb17+9LWYedAJ3kKw6vegU3wQllUYgbJ3NNC7+l
	 b9CmNUVhsrvFH5jneaBIr/shYqroE1DdF4KzhB/gn/Ycn+jYNBkiP5nfU+ZESLSpw/ZB0
	 7AD2xLbmJ6md+ekJ/UxGyb3ns+zqKtSLR0m1qjTcWG6rx3B+Cu0Z7QBmgreLakNqssPQm
	 NkYUqAVXg6804v5mVMCtP+c/Me6g/0pub9dWCxxMx8xoQIY4k7RbWiTkSNlqbgBCd8Xne
	 qXu7fhCMvYv49cQG4vIVSUOKWRnzZEzniXtfuhy/ICrz/K/HtTatiu4GAtcnE+DcWKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858348;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=iQTu+Gy5holarj5MdMv7tqh/mnxjpKMS3r5BmQwEZV4=;
	b=srbfNx+HWJmc65VsZU46f445WVi4KPIbfdnv2NGB976OrNkteFhAM1uxj+CZRgKQ4ZK0
	 PK5RlhEfMGH8z1KC8Kc3IYpAc5Xn/As8a264tjYIIzxSxglreStwu6dIW+1SMKbtqbdIw
	 7USs8yyaWipTyQ1LOBW9S2uiqJO/P5LkUzKe9sFHxm4VkPDvLeWb/LSIQNH63DgxGsgH4
	 9vCjnftPSJZXAeub4FQr9Yli47A3u4Ao0mA1vFRqTt6AWQmyefMUJicz/d4qcybdkRaE2
	 9YlH+55n8c48zq+/Z0+WtTvh9gJOrOxGUy2iGoA9XFaZZ/4tTFHL9GF7Rr5pbCTLY9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VDP7bCp1;
	arc=none smtp.remote-ip=95.215.58.173
Received: from out-173.mta1.migadu.com (out-173.mta1.migadu.com [95.215.58.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20C8606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 02:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F20C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VDP7bCp1
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=y/g4R4etF+25Q2kVELVg91cgasFYtlvFOEFQBX1AqA8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798858346; v=1; x=1799463146;
 b=VDP7bCp1rH6DQPLOMoWPQRf6qIPahS5TchjGHc7S5Js+knFKjqruGtOLLT8j/58UqIGZnjEm
 OnRZLpuvGl/q4ZB0SvAYh7gAWP0cpsUdary9yfa5YRUHnfxRVkYM4MzKG70dydcLr9XJzJLZ0sO
 4buK289KJH7P3r7lvtfhSZLA=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9dd22962d420cf74;
	Sat, 02 Jan 2027 02:52:26 +0000
X-Mizu-Trace-ID: 9dd22962d420cf74
X-Migadu-Flow: FLOW_OUT
Message-ID: <8aa11fc8-766c-4bc8-9ff5-0c917b70c064@linux.dev>
Date: Sat, 2 Jan 2027 03:52:25 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] Input: ff-memless - preserve FF_EFFECT_PLAYING
 invariant across updates
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Ian Rogers <irogers@google.com>, Vicki Pfau <vi@endrift.com>,
 Roderick Colenbrander <thunderbird2k@gmail.com>,
 Sanjay Govind <sanjay.govind9@gmail.com>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
 David Heidelberg <david@ixit.cz>, Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org
References: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
 <20261224051820.3549373-3-dmitry.torokhov@gmail.com>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261224051820.3549373-3-dmitry.torokhov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/24/26 06:18, Dmitry Torokhov wrote:
> FF_EFFECT_PLAYING tracks whether hardware is currently outputting force
> for an effect slot, and stopping an effect relies on it to decide
> whether a zero-magnitude update is needed. Clearing FF_EFFECT_PLAYING
> prematurely on effect upload or gain changes breaks that invariant: if a
> playing effect is updated or restarted with a delay,
> ml_get_combo_effect() skips it while state->play_at is in the future,
> leaving the actuator running during the delay and causing a later stop
> to skip the zero-force command. Similarly, restarting an effect without
> clearing a pending FF_EFFECT_ABORTING bit can let the stale abort cancel
> the new playback.
>
> Keep FF_EFFECT_PLAYING intact until ml_get_combo_effect() actually stops
> or emits zero force for the slot, including when a playing effect moves
> into a future delay window. Clear FF_EFFECT_ABORTING when starting
> playback, and skip triggering a playback pass on gain changes when no
> effect is started.

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Fixes: 7d928a2b14ee ("Input: unified force feedback support for memoryless devices")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---
>  drivers/input/ff-memless.c | 23 ++++++++++++++---------
>  1 file changed, 14 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/input/ff-memless.c b/drivers/input/ff-memless.c
> index b772be6e5de2..afb7e745d884 100644
> --- a/drivers/input/ff-memless.c
> +++ b/drivers/input/ff-memless.c
> @@ -29,9 +29,9 @@ MODULE_DESCRIPTION("Force feedback support for memoryless devices");
>  /* Envelope update interval in ms */
>  #define FF_ENVELOPE_INTERVAL	50
>  
> -#define FF_EFFECT_STARTED	0
> -#define FF_EFFECT_PLAYING	1
> -#define FF_EFFECT_ABORTING	2
> +#define FF_EFFECT_STARTED	0	/* scheduled to play (may be delayed) */
> +#define FF_EFFECT_PLAYING	1	/* hardware is playing the effect */
> +#define FF_EFFECT_ABORTING	2	/* stopping, needs zero-force update */
>  
>  struct ml_effect_state {
>  	struct ff_effect *effect;
> @@ -342,7 +342,8 @@ static int ml_get_combo_effect(struct ml_device *ml,
>  		if (!test_bit(FF_EFFECT_STARTED, &state->flags))
>  			continue;
>  
> -		if (time_before(jiffies, state->play_at))
> +		if (time_before(jiffies, state->play_at) &&
> +		    !test_bit(FF_EFFECT_PLAYING, &state->flags))
>  			continue;
>  
>  		/*
> @@ -362,6 +363,8 @@ static int ml_get_combo_effect(struct ml_device *ml,
>  		if (__test_and_clear_bit(FF_EFFECT_ABORTING, &state->flags)) {
>  			__clear_bit(FF_EFFECT_PLAYING, &state->flags);
>  			__clear_bit(FF_EFFECT_STARTED, &state->flags);
> +		} else if (time_before(jiffies, state->play_at)) {
> +			__clear_bit(FF_EFFECT_PLAYING, &state->flags);
>  		} else if (effect->replay.length &&
>  			   time_after_eq(jiffies, state->stop_at)) {
>  
> @@ -419,10 +422,12 @@ static void ml_ff_set_gain(struct input_dev *dev, u16 gain)
>  
>  	ml->gain = gain;
>  
> -	for (i = 0; i < FF_MEMLESS_EFFECTS; i++)
> -		__clear_bit(FF_EFFECT_PLAYING, &ml->states[i].flags);
> -
> -	ml_play_effects(ml);
> +	for (i = 0; i < FF_MEMLESS_EFFECTS; i++) {
> +		if (test_bit(FF_EFFECT_STARTED, &ml->states[i].flags)) {
> +			ml_play_effects(ml);
> +			break;
> +		}
> +	}
>  }
>  
>  /*
> @@ -436,6 +441,7 @@ static int ml_ff_playback(struct input_dev *dev, int effect_id, int value)
>  	if (value > 0) {
>  		pr_debug("initiated play\n");
>  
> +		__clear_bit(FF_EFFECT_ABORTING, &state->flags);
>  		__set_bit(FF_EFFECT_STARTED, &state->flags);
>  		state->count = value;
>  		state->play_at = jiffies +
> @@ -468,7 +474,6 @@ static int ml_ff_upload(struct input_dev *dev,
>  
>  	if (test_bit(FF_EFFECT_STARTED, &state->flags)) {
>  		*state->effect = *effect;
> -		__clear_bit(FF_EFFECT_PLAYING, &state->flags);
>  		state->play_at = jiffies +
>  				 msecs_to_jiffies(effect->replay.delay);
>  		state->stop_at = state->play_at +
