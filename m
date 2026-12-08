Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749311;
	b=Kl3tECz28y81jBZW44SAJkRJANr6ELiP449+oJ1o75k2osjAZSDj7xenr1wIyAzM3V+J
	 48Wze/Rd5OwwwOW9hn+tB9QGoPuwK6BCxEsFgy8o6kjS3A/fnToa2361TPAblwCtmxbhQ
	 2c7BAKPjXmd8LUfQLCrj+XGwiONP2SikXZC+9rb+WT+emWJEKnppxKv74TJgsOGhk+Squ
	 2d+9ui7yfT82SErgUqXYbBps/xWMcegb9Vo0vNtP6Y0djfheCKWoZ29oTH4+R4/2QG1K9
	 R9r0IJ0HBjH7UMcrTxeyo6HPK3/k+9QfweI2qctlAj+WbZD27O0dqtFwSzyx+IENBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749311;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cAx66+E0ZJO5tBzR4Knu0lgfpmxpILcJvtEFa98qyF8=;
	b=rtfFqPJOxtYtZeqeCKktZeRxGYuLDHWzCelkd3X/sc0x7cc1mUNjCnUI39UPiM3wCbLu
	 X55f5CMp7d+LnZUKfKH1S/eYnwHWlP444MZULlGlcmHKwD849QC6PwJ2kPsqZ7oo3t9NT
	 VbY6iA2zF4onXKjjXXREJFGdCB8yu1LtgVMkeOpWjZD2sJYQCRlU/JiawOFIpyQk+NMKz
	 JsUudDvyo4PWr3qXPTtZ0VIh7pVhlC4+XuqjLGb5kADT8AGXSnMRLwJ5JVGRqvlEgvx4Q
	 wiHf57DE1AAOc8LAecUoI79vyteFrhcYkG2YqwIUGCskzV8EuB7HX+tL8SdY2Qf3GPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUfB24qM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AE2606A339;
	Tue,  8 Dec 2026 17:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUfB24qM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F92F1F00A11;
	Tue,  8 Dec 2026 17:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749311;
	bh=cAx66+E0ZJO5tBzR4Knu0lgfpmxpILcJvtEFa98qyF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cUfB24qMOjPzjPpgvMk1N6tJaO93aKZYbW2iGPIDOrfLFX42hTWdr7BEPTvVkaYRv
	 O9Kg1iZjPqgZbTvNf7xcbneChbpkvh0Vp9AeBXhJNyNHP4fInp0fq+xaTsBdeyQ19L
	 bKYNoCQu8RrKtf1eLUEIbLqGJEyXWmJ62fqb9Ba/u7S2I877IxBiWs+Bvhr0i5yZHj
	 onUWsIixsciJVj1e2SH1GSegnA/ufmBAGiOqQvNZ2uk6lmIfEEjeKUy8dVY+94h4br
	 CsM/pJ0a7sYpuhd0kjk+Cm+znTDJ1XCdrsrMbjQX5mkLxLkQ1RyJAYPP5KiimBdJ2i
	 rmK6Fh+TkXNQw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: Re: [PATCH 6.6.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 12:01:21 -0500
Message-ID: <2026-12-08-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208103526.781787-4-andrey.misyrov@gmail.com>
References: <20261208103526.781787-4-andrey.misyrov@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Go to out_release_fw, like the other error paths after
> request_firmware().

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
