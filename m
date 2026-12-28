Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437239;
	b=Mfq4Yq2xe/29IFpmYgHQtWOONNK67uqw0c2tNSCmhXk/asstZRmPOf3UsyQfy8YfFAWL
	 YnSMEwcDYaGV0f4g6mG3T1FDfMltjhJSipaqqc/tS4nmjH7k6UgPny+an9XKCqdW4E5O1
	 ye8Sd9DIUizwi5E6gGFpsy4KERA6qXXEn9pxGJHUxnCNmFtCcygAfs76OyaIlqNm+aMbY
	 yGYoUQauSlOYKHEufe7GkYpArc5O202usT9s0iXBpBgKudq3m6a8SFdjpHVcIRYToQIhp
	 3C2+fy/WgslLmeJWcVhHMllC7iGCcu9qOyVg/lEqpYq8BFrSDge1NWwco121QqTSczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437239;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fDaqr+1aK0rNYd6lj/4GmoD7cFQy3vA5Hc9yMQItLjo=;
	b=ooOpO5EhowJP115jMwPxv8dBoA4Lg1ASrrotBsG+B4iNeDRxkkePAPp8VVaxmoDMEC0a
	 GdGu3Wqu7CrKEFjfS1551OWmgOcWG200JCoPjCC0GdsPutLi9D0ygYEtX+Ux5vJFQoRr+
	 wvNFWgbAEwyDDqCY36l08e9XAkFt12hXh4heBIrdpyV+2F79qGQdU/F8HT0lJVBEF/rw9
	 5wSoc1s7LHf9v0YwrRGE6MzIYmeWPZCQB5sskU1hcgPF30imMiypA1qv/b9rw7UBw+2ST
	 stT3xyCFkloR6XwDqyUhShOwFf/UrEx/cvrWu6Biz8owSa1839wsoEMdWWVvI9k4UzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIWGuKdv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBF9606A685;
	Mon, 28 Dec 2026 05:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIWGuKdv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250A11F008B4;
	Mon, 28 Dec 2026 05:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437238;
	bh=fDaqr+1aK0rNYd6lj/4GmoD7cFQy3vA5Hc9yMQItLjo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DIWGuKdvG5GpJOBdZgHoFAE7c9zDjAsfFJdixAKTglB0p4OlymmBwgGyTvOFIzzrx
	 2NdvchMuP4JCzY0cW/nBNhgzVy5ubZf5aiLRRaXJsHT06tJDBb7dpGB+cDP/PH92k+
	 YbEMWM7f+rCGJY32TKwd8Je/2WtQmKfqTBKUGw6EprmTPYJitLAlbSRaWKQM73FDai
	 R+WqWFUF4ri+NFUPgAu1OrYoSrvY7j6MEMEz9IjPGNAgLVYpK0l1GTQOTp+q2bVGh4
	 36lR7Tsrd/SsLDMqFYIiJ3E02Jgt3wKxbh67Di/UOxZP53nBcKBUXxmHxkazQt8aje
	 VQzl+GFiiJhwA==
Date: Mon, 28 Dec 2026 06:53:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harpreet Saini <sainiharpreet29@yahoo.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
 sensor
Message-ID: <20261228-enchanted-corgi-of-effort-70c98e@quoll>
References: <20261227-paj7620-v6-0-52ecb46c36b4@yahoo.com>
 <20261227-paj7620-v6-1-52ecb46c36b4@yahoo.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261227-paj7620-v6-1-52ecb46c36b4@yahoo.com>

On Sun, Dec 27, 2026 at 06:26:24PM -0500, Harpreet Saini wrote:
> +  linux,keycodes:
> +    minItems: 9
> +    maxItems: 9
> +    description:
> +      List of keycodes mapping to the 9 supported gestures.

Seems order of items matter for your driver, so you should list the
items instead.

Best regards,
Krzysztof

