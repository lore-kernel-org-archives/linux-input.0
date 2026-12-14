Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279121;
	b=xQHY9DLnWoC+cOGUVn5bFP4y3DCOc4aN1FWC0NkjleFltCAK5EslIoAm0PumBh2OvDEc
	 CZG6AZQz8HwFlMrKxzODjzIZ1UNB3lTNgxq4o5xpyaXSenvSOC1HkVOCm4dkOmUY3HwoV
	 YzTYbwgsFtWKwkPI5v8s+GjYxI8tOwo6KNxENl/nPBpei6HbmKOB+alwhquq+YgndfShE
	 JP7zQ5vF1Dbaz6aGENyG7toX67toKhA5hoX6HFr7EXkhSF+gHyrwCsPe03IcVYpSoRecr
	 maMSIT/3xdMsJEwvKD7BETdk9V8jGhPlTscdZJ/SXOA3IJRl0P1bq95W2l7+FATmOaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279121;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=p8jEbRbDqMSRWe8pZCteqSxssfqTbdLur076Ah9xpHw=;
	b=xLZDLKDIzz43MmzW0dWpUxJp0Vxm/5HDpuExk8QhksMo9S5TB7vaaB42ncqFvYeR3zwk
	 duR4RRQl/KijCxoY5KzdwcXLplO5PbAfYyzHJqq/UN1itapGlqWKVwVe8GwnASakgvatx
	 vnqhhxshZ716nwoC69QdoQ5Zssh6hNOhgSPbGcbA7wZpCRj+xuRyQyJWjCc4ccoP99anF
	 EB2AcWlLNvk3HeSdhxoPs6PZ5HdRdJoAEplNXuVN43/pk+FWfNAiAGvHhrpwXuWfVEP+z
	 rDgRnJeqqoAIu8MOy5DY3vepYdJ5zTPWP/Ryo1NdbOdW+TZaqzOwYLON/M2YFD76BJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X363WKsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5F7606A324;
	Mon, 14 Dec 2026 20:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X363WKsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 218961F00936;
	Mon, 14 Dec 2026 20:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279121;
	bh=p8jEbRbDqMSRWe8pZCteqSxssfqTbdLur076Ah9xpHw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=X363WKsbiC9+FkrdsEvUeMZ4a1sE0E7Jhni8oS3YUHCz3xaaQkkzscAPC9ycPG6bP
	 NoztL5DzO9nkYJcAmz8Sd8McC2jvAZxijwukKp9LoCqH4drmgp1KxsCCphSdpxK1ID
	 si6XH+jHuPkxQV55yDL2FfCwST8P9rxdIdJPszMSHzNXfzf52y//8oQ2/NpKci7eeF
	 ymyMXA1bkavCVOW3aHAkvgFqVrCymqBnsVYTT4xVRsL6vyyov940FkncSE6J/eJ0oY
	 XQlKNZ8HdHjggH9i3F/jSa7bFWvT2WIayZ1XkO5utLz9mG3WVQPZDBMvRdPUVqEyJU
	 7WFkhZCIBKyUw==
Date: Mon, 14 Dec 2026 21:11:59 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>, 
    linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
    kernel@lists.opengamingcollective.org
Subject: Re: [PATCH 0/6] HID: hid-lenovo-go-s: suspend, resume and RGB LED
 fixes
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
Message-ID: <5n4qs7rr-9374-927p-7p54-p11nqs378r09@xreary.bet>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

On Thu, 10 Dec 2026, Derek J. Clark wrote:

> The driver configures the gamepad by querying the MCU after probe and then
> registers the configuration attributes and the multicolor LED. Several paths
> around that setup and around power management leave the device half configured
> or still reachable after teardown, and the brightness callback can be reached
> from a context that must not sleep. This series closes those gaps and corrects
> the reply handling that costs a needless timeout. All six patches are fixes,
> each with a Fixes tag and a Cc stable line.
> 
>   - Patch 1: Stop and close the device when the configuration probe fails.
>   - Patch 2: Mark a reply as stray only when the wait expired or was interrupted.
>   - Patch 3: Cancel the setup work on suspend rather than disable it, so it can
>     be queued again.
>   - Patch 4: Queue the setup work again on a resume that leaves the interface
>     unreset.
>   - Patch 5: Register the RGB LED callback as a blocking brightness op and close
>     its gate before the transport is stopped.
>   - Patch 6: Retry the MCU queries when setup fails, with a delay that grows on
>     each attempt.
> 
> Derek J. Clark (6):
>   HID: hid-lenovo-go-s: Stop and close device on probe failure
>   HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
>   HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
>   HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
>   HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
>   HID: hid-lenovo-go-s: Retry the device query when setup fails

I believe the races that Sashiko pointed out are valid, so I will postpone 
this series for now.

Thanks,

-- 
Jiri Kosina
SUSE Labs

