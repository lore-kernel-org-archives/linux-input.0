Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539506;
	b=aJg6oWG+8YRi9k1ec6vCjh/6/JF2sgksFLYPOfIgxrnzpTkQ7rn8U7Q8KdibPKOMJBHi
	 PPOK37WFiJtKf4TgKhgqT7Ubjy2ZmQWrsa1rlQt/zmLX3v/rHEuGQXGVgtXQXX4E5vkL2
	 2PjFuDBfXuRIn5ycWjuqsacShU32NCXa2BXXxP6lSixVnWPIP+qedWJPMhweYwhGZdI3W
	 gnUC+k+HHlNCkkyXGbH7ky1Gwkyn+G4QjOm06tYGIHcXJjO/Juyv6ntudImK6M8Ch/KI9
	 /uXo5VWaAO2xG3NuoQ9/uW8Ci7myjqz1MLgV3rDIARyFr2iF8XrtE72xJBrRvk48x5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539506;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=HTScTGDa2wLPFOd7kJZHMtWFVx4tMMDQ6pMQNFK2+34=;
	b=fA+TWBm57sZn97ZW+cxO2ea5E1HuQRBAlWAftBgIl64prifGHNofSImZejZzMEZFBrRy
	 REYFxr14uh46fIN31K4cWMOznvDfj9/EujzVZmLXoVKnpU0MyfN01HHHXqq/g/xV+mVYR
	 GAjEmJCcCdecUacDtRAkSmzkRJbD/R+gK8uXk59ITM1VBZn1pOlFHECky/F9XbavYTsSG
	 EOoltWkiIBytsIFsjg98Yjf19oYhzVQUzm58S294ADZBT+jG+nvMWPYg/a3aWq1QdAZTM
	 mtnnUcpr3EzWzcyISUJ29mIyg3i/41IGEwDRypxm7J7KrOXPSWeicm3ZrsibRoesenw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7NLVbai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6563606A31D;
	Thu, 17 Dec 2026 20:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7NLVbai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F14F21F000D9;
	Thu, 17 Dec 2026 20:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539506;
	bh=HTScTGDa2wLPFOd7kJZHMtWFVx4tMMDQ6pMQNFK2+34=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=U7NLVbaiUtVaNgOtLbI10lug3XpFvMlw0Leejtl6k1s6MO8Eo/m5ggupmSWPo45n7
	 OJasYqfw0An9b05gIIpOGo6Boire9rRM/M+9CZyZDzy6X/X2/V/rhBJ/i8Q7zGFYtC
	 IDdu9zWdXW9Ao/bzJwVpHkdHGLulczXujgr7t1zIjAsm63m5jEAz/ZR/S7/5qUC+0O
	 u0aGnXJSAZsFCwnGmoR+o5pVoB9ydrSDQW+fuCd2jOsC5zIqiQfw0ednaEp/npsCYo
	 6dbOHYOcfVGiw9GWKYRFxq+xQ23dQb7yLfHrnVHfGZXUlTeL5I3NbE4qXMlKWNyFY0
	 Hkpf4WILAas8Q==
Date: Thu, 17 Dec 2026 21:31:43 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: hidraw: zero the buffer used by
 hidraw_get_report()
In-Reply-To: <q60nrp7n-553q-oo66-6sp0-3856rs5o3p1o@xreary.bet>
Message-ID: <175r160n-6spo-3npr-nq2o-nn09rss4o145@xreary.bet>
References: <q60nrp7n-553q-oo66-6sp0-3856rs5o3p1o@xreary.bet>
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

On Wed, 16 Dec 2026, Jiri Kosina wrote:

> From: Jiri Kosina <jkosina@suse.com>
> 
> The bounce buffer is allocated with kmalloc() and is then copied back to 
> userspace for the length reported by the transport's raw_request() 
> callback, clamped to the requested count.
> 
> If a transport reports more bytes than it actually wrote into the buffer,
> or leaves part of it untouched, uninitialized kernel heap contents are
> copied to userspace.
> 
> Use kzalloc() so that no stale heap data can ever be exposed.
> 
> Fixes: b4dbde9da8ec ("HID: Add Support for Setting and Getting Feature Reports from hidraw")
> Signed-off-by: Jiri Kosina <jkosina@suse.com>

Applied.

-- 
Jiri Kosina
SUSE Labs

