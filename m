Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269937;
	b=c2ks9vlikWYVvFlzsaD9RlDadbvoWddXxC+CWZBe5A+iLPUu40FtNHNdImFNnPx+oudL
	 LmAPnPkeIQfNrAFksI6x9kIPdoDa8psBJ77Zt03G2jmftTDl3tJR2Z6ktZxbB4JYzw+9u
	 JolYQAv5nBxfKFIMzuBamnDYGJemqXqao1wjrPwQQVz2b4yKfbBG/XuTZ421Q6rJpuXvp
	 bwMw7VTJKIm+0bTAEtZVdXu9BvWSnf2BvUAumVskl30k91P+SuZwUEUbKm2JQmzSwDIcd
	 yvdY5zubUuZPT0+XlFks9MXSXAZTGC+6htRQawDIu+IIGjpJzgBHO3P2uYZeMMof6lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269937;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=MQCfRtdZhFy9aYPCPedrKlGf+rVdrzd39cDq1Pkqo9M=;
	b=DCmUchlEWsQLE5KJQPXmYFCSPVLIG7LM90dZ2C1C+NFK/hmHY5+QOLtZd+iMl5Zw2MMW
	 Skv+sxfffGguzCyJtSklC2rHDaVeTG/k/CNWkF/gIacMkn5kZEH/hQZ2zF9cBSWEuVmS2
	 pJc9+FQ+4OgRTIyT5LSFZYi85J48bN4upxDlhTjuMlqL2BNvWoupSo3e/Sdj2VlHe6mZK
	 24E+RoNjts83qrkMloCfaMzuk4Y5cVP8rl5kBAV86gujP48LLL2hjNw6yWgqc7kc7+fLH
	 JVoV0QaKdR8jZwQvjK69GjSthuYnwC1TahB/D0RuEstPzyE92/3SNjL1DgSp2/nCFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2btiwdb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BFD606A31D;
	Mon, 14 Dec 2026 17:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2btiwdb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAE4E1F00936;
	Mon, 14 Dec 2026 17:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269936;
	bh=MQCfRtdZhFy9aYPCPedrKlGf+rVdrzd39cDq1Pkqo9M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D2btiwdb+DxUtSIYihvnh5oSLKrvvFgMcnhXLPdTDwjlADci5Qoe5zJeT+SMM44XZ
	 ZPPkE4UapZNZIkgawjUUl+jgi5Z1GxOOrUJmUxmu6HcgujaZ0hoR9epdL0p0RRgKNn
	 GKZRDB81pemXc9WJmKPEVSuUXhMFge+CfgLvRV/rSc/2FJwUS9z/Y7tmb8wtC9EswJ
	 370z7l3JzQPkOUFeg+svy7AIXLQ+A0H493uGAiAh9e+sqrnh0+ZvoFsyTGN28PbN0H
	 qUcWIyaj1QiaPYURo9Rd2VnLuAgDITTyA7UcTYHQNpTQFo+rD8p+qD3fEUztMiUaNJ
	 63xAL9NkQ3Lqw==
Date: Mon, 14 Dec 2026 17:38:51 +0000
From: Lee Jones <lee@kernel.org>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Jiri Kosina <jikos@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Zhang Lixu <lixu.zhang@intel.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 4/9] HID: sensor-hub: Serialise synchronous read
 teardown under data->lock
Message-ID: <20261214173851.GQ4353@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
 <20261213170910.3500930-5-lee@kernel.org>
 <52832655a045258239cf69d8572bb5d22f3911bb.camel@linux.intel.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52832655a045258239cf69d8572bb5d22f3911bb.camel@linux.intel.com>

On Mon, 14 Dec 2026, Srinivas Pandruvada wrote:

> On Sun, 2026-12-13 at 17:08 +0000, Lee Jones wrote:
> > sensor_hub_input_attr_read_values() and
> > sensor_hub_input_attr_get_raw_value() set hsdev->pending.status under
> > data->lock, sleep in wait_for_completion_interruptible_timeout(), and
> > then clear hsdev->pending.status and consume or free
> > hsdev->pending.raw_data without acquiring data->lock.  When a wait is
> > interrupted by a signal or times out while sensor_hub_raw_event()
> > holds
> > the same spinlock, sensor_hub_raw_event() can memcpy() into the
> > caller's popped stack buffer in sensor_hub_input_attr_read_values()
> > or
> > race with kfree() and leak kmemdup() allocations in
> > sensor_hub_input_attr_get_raw_value().
> > 
> > Hold data->lock when clearing hsdev->pending.status and detaching
> > hsdev->pending.raw_data in both helpers, and clear
> > hsdev->pending.status in sensor_hub_raw_event() when completing the
> > request so only the first matching report is consumed.
> > 
> > Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
> > Fixes: f784fcea4506 ("HID: sensor-hub: Add
> > sensor_hub_input_attr_read_values() for multi-byte reads")
> > Closes:
> > https://sashiko.dev/#/bug/linux-5bd5ea7c-72f9-4f22-ae1d-00915390f085
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> 
> I already Acked this patch before. I think this is simple rebase.

Yes, I dropped the ball in a few places in the regard.

b4 should apply them by itself.

If not, I'd be happy to [RESEND] with them applied.

-- 
Lee Jones
