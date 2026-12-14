Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280216;
	b=znqMTbETFaA7vyTDMQ+7G//KwcIJIegRbjGnNxwXaFLUA1kVrtsxTqvRi11Ma64G5bfV
	 KM0LDsbvhrd4+JZyKjyvLg4N5TXtvfHc2+SvDQquMKV8uBIgipm8RFFaWegld6hoZ/X3R
	 +MAaExXzqhWoHFrgOh2WuFmOdthACsCyAnzFMT/6fL9cnYCRAfx7r0ziNur/Me4ToVf3C
	 rbRO37NK7m6z6BsWUkoMBdNVxZGdYccai/3L6kz9B4CqzAxj8DXxYm0JJyalfY9k2FZLR
	 6HSSWbsCRazvehPSIhNPHdpogM0W9rJhkVDt/BU3cUn+SF8osbI9sOxEM6rT1DlLC0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280216;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=PcjXwu+kGS6g4XjYNdgdQ5yXOTlQ3bfFLEEYv8A/9jU=;
	b=V2EECHqqYDkddZi2pO/9dcBNqqdGnuH4wsTylD0jFoxErk7v9abQO0w6Ezfe3puujMfr
	 oJLyX4YPpEYnOy3En0VID2Ox6KFOcVp2Wgrtz5omDNiSdhIZKys9XPYJpfWNfbA/RdrQE
	 40hL58KvSoZnZhtGOMZdKeaN288UrogtYB75+qVZJ3zMYfxktviMl7q6Yc3P19Bbk50YO
	 hVHT6jqktHqc7hLDe9usCGRJEYtwdJwF9alfghhvUTiyv6L+n/Q+oH9ct6BUC29IkM7km
	 FSETOhLFqYpz4e88LbWx6pFdCGpgWtl1/nPQ4ksxOSNsEpoq6hhkyTWfRKvxb69N72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0Uiz0U3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFC1606A334;
	Mon, 14 Dec 2026 20:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0Uiz0U3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6D301F01564;
	Mon, 14 Dec 2026 20:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280216;
	bh=PcjXwu+kGS6g4XjYNdgdQ5yXOTlQ3bfFLEEYv8A/9jU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=B0Uiz0U3IrKw3pkeQ2n3l+9/0YrpCnDSO/CAV+zG1sDP9PZ6AcEVP6Z+h/k/Kc6CA
	 7ea40iWX6TGGKDwVzPwrWp1cDGTeISgI+ImGUKqQTA0/eXXbOWcDJ6n3ArnhfwlEiF
	 KDEijwGhukqpOMI7Y0fYdQ85SkQD7gxgq8ppz8ceLjHv626E57/XzV0BRP0+1lAHFL
	 uzCyz1TX3kOBBoyuYGC1v1wgotZkVeVPIFsyqmaxYCXijZdVk9jq/VNV46zCHxJlhk
	 xg7jgg/hfe4IGdBc5oCBRxPzxsE20hwzWkwogPK+5DUyDFUuSwNSfnjnpQsAgdJSAK
	 oM9UV3YLVmrlA==
Date: Mon, 14 Dec 2026 21:30:13 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Ayaan Mirza Baig <ayaanmirzabaig85@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
    Jonathan Cameron <jic23@kernel.org>, Zhang Lixu <lixu.zhang@intel.com>, 
    Zheng Shuhao <viennaoffh@gmail.com>, 
    Arnav Kapoor <kapoorarnav43@gmail.com>, Lee Jones <lee@kernel.org>, 
    Heiko Stuebner <heiko@sntech.de>, linux-input@vger.kernel.org, 
    linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
    syzbot+fb951970a334aaff00ba@syzkaller.appspotmail.com
Subject: Re: [PATCH v4] HID: hid-sensor-hub: avoid lock inversion in
 sensor_hub_remove()
In-Reply-To: <20261123145505.1295929-1-ayaanmirzabaig85@gmail.com>
Message-ID: <4nq17r77-q619-5683-s281-56o4ps6q6362@xreary.bet>
References: <20261123145505.1295929-1-ayaanmirzabaig85@gmail.com>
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

On Mon, 23 Nov 2026, Ayaan Mirza Baig wrote:

> In sensor_hub_remove(), spin_lock_irqsave(&data->lock, flags) is held
> while calling device_for_each_child(), which iterates child devices via
> klist_next() and acquires the driver core's &k->k_lock.
> 
> Because &data->lock is acquired in softirq context by
> sensor_hub_raw_event() while &k->k_lock is acquired elsewhere with
> softirqs enabled, nesting &k->k_lock under &data->lock triggers a
> SOFTIRQ-safe -> SOFTIRQ-unsafe lockdep warning and risks an ABBA
> deadlock between process context and softirq context.
> 
> Move spin_lock_irqsave()/spin_unlock_irqrestore() into
> sensor_hub_finalize_pending_fn() and pass data through
> device_for_each_child(), so &data->lock is only held while inspecting
> and completing each child's pending state after klist_next() releases
> &k->k_lock.
> 
> Reported-by: syzbot+fb951970a334aaff00ba@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/6afddf21.a11fe2ad.1b4426.0003.GAE@google.com/T/
> Signed-off-by: Ayaan Mirza Baig <ayaanmirzabaig85@gmail.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

