Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519517;
	b=ZCDMHHrfI3a7oJBZ3uxQIZs6IhVDIh/nBYSLuaQym7jGdtGM+tlWTYa2Uk75vca+oNLb
	 KoNvuK8YTp/HCZNWLojCT9AmIRATYYRtVVQ7YCeUrikzoRYtsfAjHkHxwjfNkFz9jvFc1
	 CovwiPhX9rKkrDJDpTFUBavzvvZ9zLr4K2vSUB7ve529rzdIVBkoH5oCbW2CGEltpWkK/
	 LtwdoqIK8TcqNPQdEiNJkKOs8ErYMCJFJY+GOYDY5bXmsgTAHy8MwHh5wE/drsc84AgK3
	 1IhjkaszTEH2B+BIqpsMaep/gAx1N478KpcVC099rOkMWl4O0m8Zj+asQha4xG3ljtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519517;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=Aoaera+VmF5JvCDEEn5Uqsmk0qHdVcmyMavqMIY37Tk=;
	b=062lBIIQBpDrbQItTud6FdYYQI8eWBP+ttir3aBG6l6Zy5LGhlHTZYvYheOaxh1z3Lg4
	 5a+pGW5sirpqj4G/gANa37PsqBwMpMiAza5/7lc0GgnJCC2VWBpovY+B0IVQkBjrVhsmd
	 Pw5ahV6lnngH7I26uewomoaWGJG6ZpKjro7qYALOwVwxUVelLV4zw6EfoTuRXI0wU/2RG
	 7c77Bt0Bkd8gettmX3KFZKUYhl8xYpNcidPgoRrrPYvDiepmikTXM2LC+X8Szhiyz9VeF
	 DRcFHVuI5y9SEsP4MiUvwBdjHbdvZiHUjn9unSBEKp8nUK5yTuVIHcV774chI0El5lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gq80oiS1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE48C606A31D;
	Thu, 17 Dec 2026 14:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gq80oiS1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1AE11F00936;
	Thu, 17 Dec 2026 14:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519516;
	bh=Aoaera+VmF5JvCDEEn5Uqsmk0qHdVcmyMavqMIY37Tk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Gq80oiS14rIAXdoVppgvdyl97jJT+TyHzrVosIh9QnVelM/+6Ws9wL7H/XOI+xNkB
	 3jkys82zgg+SOt8BrE26hUM8vx5jAexQdEt2UcXhA9vDTMrFCfupR3eRvEcmjzYTnx
	 fOjrl2+7U04w/sh+K7n2nMU/28Deg7Blvkxn86Fst+MZeMcD3TZN8y7Hukw8pvEdqw
	 hPMm7WBfYgTZQQhMioXGEsiiagPftyQS89W/4qc1Z2xkoYRUkUsPkHH+fpKBrJxDsv
	 dvU46x5TnKDK/lG66TRoa6utaOBwbIrs8ABPLWNZQUkv1Jwcg6mH5d9Y88BBylsMc7
	 FhRiOeuzMQRQA==
Date: Thu, 17 Dec 2026 15:58:33 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: hidraw: fix hidraw_instance() race with
 disconnect
In-Reply-To: <r72s23r6-2pss-r286-338p-4p4r529n8057@xreary.bet>
Message-ID: <605o8145-o42q-n363-r3pq-4825349868oo@xreary.bet>
References: <r72s23r6-2pss-r286-338p-4p4r529n8057@xreary.bet>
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
> hidraw_instance() reads hdev->hidraw twice, once for the NULL check and 
> once to dereference it, without any protection.
> 
> A concurrent hidraw_disconnect() can clear the pointer in between, which 
> turns the dereference into a NULL pointer dereference, or can drop the 
> last reference so that drop_ref() frees the object while it is being read.
> 
> Load the pointer once with READ_ONCE() and do the access inside an RCU
> read-side critical section. drop_ref() frees via kfree_rcu(), so the RCU
> grace period keeps the object alive for the duration of the access. This
> matches how hidraw_report_event() already reads hid->hidraw.
> 
> Fixes: ede179fbd571 ("HID: hidraw: Introduce hidraw_instance() helper")
> Signed-off-by: Jiri Kosina <jkosina@suse.com>

Applied.

-- 
Jiri Kosina
SUSE Labs

