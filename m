Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858682;
	b=ADeRvREHblA1i9J1HzAa3ekN4bfK/Ob4gDmNtsqoby2eiDxV5rrhrHtIHJhLAXEI5GEF
	 U28c+wJ6YLldC4xuWhwkd06wfx1ago18YpPAXgQRyHVB89b4tDlqJzQFvX+W9zhb8tGuZ
	 aRRNZra0VEXzF04JJosMFS5vSp3AgUbPF1O/3iDkV/6hjRtsyFZeqnPtf9/TKgCNGtH8c
	 PlCdv8D/4QDqzEnqjQ4TPhkWYOJzd4IGO226QdvRmQy7k8sIsEEoC2QATc3/l2BkonenJ
	 +TOD412jgPu8yin9NPYvosJOsbM8jGFYVSYW1r47KItJOTaMoSMix0jeqWfq5fa0xkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858682;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=AS7znnxtv4gg6/kHTg1dVCqi2LA21b0Bj3gjRVmxH6E=;
	b=anRqHdblxnKycedwQAR6jd2wmvcW1gA7WpX8CQZwVv3d05/pKoNJN07W8YFed8t2nBbM
	 lkQUiOj5bz/Yec4pw9xKw7wK2ZELUOs3NhAAjUnKD0f6hfLHKSe7B/4493Nwv4OfTJuXJ
	 GP3z7URR/4xztWcjHqx0ioGg9nHttmlj/mTM7F/87+3I3oFhQ+G1hLVT6zepxoj/iorc4
	 oLR3Tn3FIFI3Max67VTRqG/xmk8qG/IczckIwE3FHKvNTFkDEKtzbs8KmWmbR4OmT6+bK
	 anHnITjKLt62lGNl2fNLQdGDXi2HRazveIw/bT9y0INh8BBL2CNnAij5HjgRI30+eqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MlglOZnZ;
	arc=none smtp.remote-ip=91.218.175.251
Received: from out-251.mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F8F606A683
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 02:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F8F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MlglOZnZ
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nbNW3vLzDksWeLrx/g7WBWsPMr7I4lQ8v8M28UW5eEY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798858678; v=1; x=1799463478;
 b=MlglOZnZ91FWUStTYGSLepb7SqZCwduwR1I1GVSEFWqU7aapSme4jcP22r/zK9K4z2C+dnk0
 Kai6pW7D5ipalS9t02/tOSm0acCFXP0l1j6vsqnHzdBAQ7v70o+bpWO88eo7Y1oUDDBSFVvvTH9
 JAKsqkbUWJG+37/D6GVQ1bMw=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 16af11a9aa81b68b;
	Sat, 02 Jan 2027 02:57:58 +0000
X-Mizu-Trace-ID: 16af11a9aa81b68b
X-Migadu-Flow: FLOW_OUT
Message-ID: <17234819-8223-48a9-83dc-10342cde51e0@linux.dev>
Date: Sat, 2 Jan 2027 03:57:54 +0100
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
Subject: Re: [PATCH 3/3] Input: ff-memless - fix infinite and overdue effect
 timer scheduling
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Ian Rogers <irogers@google.com>, Vicki Pfau <vi@endrift.com>,
 Roderick Colenbrander <thunderbird2k@gmail.com>,
 Sanjay Govind <sanjay.govind9@gmail.com>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
 David Heidelberg <david@ixit.cz>, Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org
References: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
 <20261224051820.3549373-4-dmitry.torokhov@gmail.com>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261224051820.3549373-4-dmitry.torokhov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/24/26 06:18, Dmitry Torokhov wrote:
> calculate_next_time() returns state->play_at as a fallback for
> infinite-duration effects once any attack envelope finishes. When
> ml_schedule_timer() runs on the same jiffy that playback starts,
> time_before_eq(now, next_at) returns true and arms the timer for now,
> firing a jiffy later and sending a duplicate playback call to hardware.
>
> When a finite-duration or envelope effect has a next transition
> timestamp that already passed before ml_schedule_timer() runs,
> time_before_eq(now, next_at) ignores it and skips arming the timer,
> which can leave the actuator running indefinitely.
>
> Replace calculate_next_time() with ml_get_next_event_time() so effects
> with no remaining transitions are skipped explicitly, and clamp overdue
> timestamps to now in ml_schedule_timer().

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Fixes: 7d928a2b14ee ("Input: unified force feedback support for memoryless devices")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---
>  drivers/input/ff-memless.c | 51 ++++++++++++++++++++++++--------------
>  1 file changed, 33 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/input/ff-memless.c b/drivers/input/ff-memless.c
> index afb7e745d884..ebea2719f1f7 100644
> --- a/drivers/input/ff-memless.c
> +++ b/drivers/input/ff-memless.c
> @@ -70,19 +70,30 @@ static const struct ff_envelope *get_envelope(const struct ff_effect *effect)
>  }
>  
>  /*
> - * Check for the next time envelope requires an update on memoryless devices
> + * Determine whether a started effect has a future transition and calculate
> + * its next event timestamp.
>   */
> -static unsigned long calculate_next_time(struct ml_effect_state *state)
> +static bool ml_get_next_event_time(const struct ml_effect_state *state,
> +				   unsigned long *next_at)
>  {
> -	const struct ff_envelope *envelope = get_envelope(state->effect);
> +	const struct ff_envelope *envelope;
>  	unsigned long attack_stop, fade_start, next_fade;
>  
> +	if (!test_bit(FF_EFFECT_PLAYING, &state->flags)) {
> +		*next_at = state->play_at;
> +		return true;
> +	}
> +
> +	envelope = get_envelope(state->effect);
> +
>  	if (envelope->attack_length) {
>  		attack_stop = state->play_at +
>  			msecs_to_jiffies(envelope->attack_length);
> -		if (time_before(state->adj_at, attack_stop))
> -			return state->adj_at +
> +		if (time_before(state->adj_at, attack_stop)) {
> +			*next_at = state->adj_at +
>  					msecs_to_jiffies(FF_ENVELOPE_INTERVAL);
> +			return true;
> +		}
>  	}
>  
>  	if (state->effect->replay.length) {
> @@ -91,20 +102,25 @@ static unsigned long calculate_next_time(struct ml_effect_state *state)
>  			fade_start = state->stop_at -
>  					msecs_to_jiffies(envelope->fade_length);
>  
> -			if (time_before(state->adj_at, fade_start))
> -				return fade_start;
> +			if (time_before(state->adj_at, fade_start)) {
> +				*next_at = fade_start;
> +				return true;
> +			}
>  
>  			/* already fading, advance to next checkpoint */
>  			next_fade = state->adj_at +
>  					msecs_to_jiffies(FF_ENVELOPE_INTERVAL);
> -			if (time_before(next_fade, state->stop_at))
> -				return next_fade;
> +			if (time_before(next_fade, state->stop_at)) {
> +				*next_at = next_fade;
> +				return true;
> +			}
>  		}
>  
> -		return state->stop_at;
> +		*next_at = state->stop_at;
> +		return true;
>  	}
>  
> -	return state->play_at;
> +	return false;
>  }
>  
>  static void ml_schedule_timer(struct ml_device *ml)
> @@ -119,19 +135,18 @@ static void ml_schedule_timer(struct ml_device *ml)
>  	pr_debug("calculating next timer\n");
>  
>  	for (i = 0; i < FF_MEMLESS_EFFECTS; i++) {
> -
>  		state = &ml->states[i];
>  
>  		if (!test_bit(FF_EFFECT_STARTED, &state->flags))
>  			continue;
>  
> -		if (test_bit(FF_EFFECT_PLAYING, &state->flags))
> -			next_at = calculate_next_time(state);
> -		else
> -			next_at = state->play_at;
> +		if (!ml_get_next_event_time(state, &next_at))
> +			continue;
> +
> +		if (time_before(next_at, now))
> +			next_at = now;
>  
> -		if (time_before_eq(now, next_at) &&
> -		    (++events == 1 || time_before(next_at, earliest)))
> +		if (++events == 1 || time_before(next_at, earliest))
>  			earliest = next_at;
>  	}
>  
