Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871995;
	b=fRIWdVqztYFWIYMQBGAY0N0qKfGu2qzQyqpXzovtpqSHExjF6L5XVNVQ7VKxN4aflunm
	 nE8us+gxIt8BEs0hNxl9ubIgY0jIsQqdI9im1fLAiO6TxDrdKZY3Pw/ySs7VEqDcoYFyv
	 Ycs3c/JYs0wZi/6l7dR5vxD9CjGFPgdccdq8U5Kv3RPY3kgKQXj72GVQm1VOOFT/O0A+d
	 VtxT2gSN7mNhk/qUMlpW+JMXAGfA5WRnlze/Vkw0Y0DXDsuILbJIJCJjqfoEshyHP7r7w
	 BvW5Vt8FRCncMP7XDqa46UyMimddlH2o1GIHhg4kLLsogoNHZEZwn47PRjsek1+vR6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871995;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0v0IOdf02PHJ5dkO4O1NBfke0js4fY7SqgA/XoWoKh0=;
	b=uq5Ivuo114ss4b/qokpYG+F/R1aLWyLIRTfa/xVxeAkrBUGROqIz3cg2EjvyLxIZ58Cm
	 pKp191a6Cb7VdA2zUoIg+wkm0oruw8gmeV91tdQDj+5rIK94/Sqz88gIGHgBuwaTXpBxs
	 NpGBne9vsRzJQAdX+Cxnacn8ASF7JyaAbq6eNzMu3lKHXCwBP0PlIk/6keWX8DVfEWpAf
	 K+GbMOuBjvs7Ogf3l5OOOY3tJwEaMYyM3tqmjbIfIGZmicJd/7P88N6/VwjAUmlVPYJSO
	 q7hOR+bbtaVRjFo5N4iSaRJTyd9m5cYsJO2SSE+QQlcidolOquR4QuQd4RaIMpPs+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwEEKpI3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A72606A31D;
	Thu, 10 Dec 2026 03:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwEEKpI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DBF1F0092B;
	Thu, 10 Dec 2026 03:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871995;
	bh=0v0IOdf02PHJ5dkO4O1NBfke0js4fY7SqgA/XoWoKh0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jwEEKpI3xlnT/pRFCBs5G5fx5dhGyUC+GblRS0RjMZNvcUxOhMAtAUs14LRvx0oiT
	 i0jeQ+OheFU5Xzxd30U1ZB0j1txrTeoRzrHYwrPEIFw1Yu2CnA+vXvH6CdQPJSBjFK
	 QJyC/qXFxuRQJ3ZiqQajJ43A+kHgjEuSPuK//6ULh9R3pvmv1xG2ZpW/wCE9nplGtv
	 bSJOwYBPeHGAHthjrtRqbQh9asZdNOBKTju2B3Y54r7ZjVnS2iYkM9tWkQLUWUxpLx
	 xwb5+0p5qjlIHdh66Qm6NQAZivQsmrcDKUD0FXdyKMZPtEKdKuyr4kC4v74uke/Bot
	 /jsECLm1tkU5A==
Date: Thu, 10 Dec 2026 03:06:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: LeVraiArdox <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] iio: light: hid-sensor-prox: Validate logical
 bounds and handle signedness
Message-ID: <20261210030627.0c65b703@jic23-hlaptop>
In-Reply-To: <20261209185634.144123-5-ardox@axos-project.com>
References: <20261209185634.144123-1-ardox@axos-project.com>
	<20261209185634.144123-5-ardox@axos-project.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 19:56:33 +0100
LeVraiArdox <ardox@axos-project.com> wrote:

> Proximity and human presence sensors can report out-of-range NullState
> sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
> is uninitialized, and may declare either signed or unsigned logical
> ranges.
What do we report on the IIO read_raw / buffers for those 'no target'
cases?
