Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063626;
	b=I0p37INNVW6ZFwK8GiPMFxpuYVBLEfxGx2vRO7frgIVtPa+UWTRXyES79ih92CyhECBa
	 HdXKD39CDfpzd0tegu+ge48Cml1vtwV9Uxqom+N4yDR+CClJcXrvfZ0GhiTe+4tR1zjO5
	 qbRfae+ywgWj/+o64uGmljigp8xmPUVkDltYA8PW6/KulbL4n7YQyT8aaTQ8toj4QvSqn
	 pWMh6bt4HfglGW1/7cnCi+b+QdabEfMr/o1VwbJW9x/rtb2YYO/LFi3ECDLhHcN++gMZL
	 hlmA2OKPSKuvCEce4cTA0BF0nF560nbW7HSusXUer1SxRD6Gd6ReeQ2tH5BOCgnBZ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=r32bsbH8GzB1ff+g/HNXIiGBZ6gz7egqUA8r7IBd3x0=;
	b=feK+Y4D8E591AASJhhuGy+L2Z/jetPAlBqyt+q7eFoAo3vKFofBC6tQRFPMJ3ZmUbPEU
	 KKiiK5PjTOYAEFWshr3ZrKVvfk3gzwj50k+AVQX/BnXS4pdOgxZD/wQUJqoSofiFc64UX
	 JopaL35j+MAkaSWHqQ8LGMFXb9g/Empox2DsatXcaIff+zw5k503tA+TMRknvT/GWOXWj
	 UopnGp7VmNc1nDslv5InRpASWvf514z6+aB7spfke6WzLoMRk175zqvD2GZJpeCRn+fmk
	 jh1Tlb2pbrHsPjPONTBxv9HtL+cMRgsifgW3NnELWo5fw8tn8mCOP2/dQWP+4o3aiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy+rEEfx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C01606A334;
	Wed, 23 Dec 2026 22:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy+rEEfx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C5FD1F000DB;
	Wed, 23 Dec 2026 22:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063626;
	bh=r32bsbH8GzB1ff+g/HNXIiGBZ6gz7egqUA8r7IBd3x0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=cy+rEEfxxoznyHBEIy4/a/6oER8Gde8JQTuREfwWOD9EX3bwiB8wuOQtm5MIprAh0
	 PqxRh3W/XHSBgDs/u0NU412m60cKCgQqQkUmWnaSil35dDzUJzjklVLXBL9EX49E6e
	 WUlNxc8ENnajHfBgFWbthP8l9mJJII1QudMQSYlA5AhPhyQypRf09EYFuKzkK92BeF
	 TO5Vbzpt6CRxEsrjpnplNhZpAMn+Dp1Qz42hlgLY4J3iNOdMosiavzdBVD/Ng5Aycw
	 kggEqEiVRGBgUcPzOETAU1z6gbmWGFX5SsP2gkyc7+oz3B6BmsBvmJz2c4ckv6yoVX
	 cMuACAmAvtXNg==
From: Roman Gushchin <roman@kernel.org>
To: Rong Zhang <i@rong.moe>
Cc: Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
  sashiko-reviews@lists.linux.dev,  linux-input@vger.kernel.org,
  linux-leds@vger.kernel.org,  dmitry.torokhov@gmail.com,  lee@kernel.org,
  roman.gushchin@linux.dev,  sashiko@lists.linux.dev
Subject: Re: [PATCH v2 3/6] leds: multicolor: Adopt guard() for mutex
In-Reply-To: <5e0a9d4aa07680096cc4593a150492f7c79e42dc.camel@rong.moe> (Rong
	Zhang's message of "Sat, 12 Dec 2026 00:04:59 +0800")
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
	<20261210-leds-unregister-v2-3-aambrozewicz@nvidia.com>
	<sashiko-outbox-260834@kernel.org>
	<e24f31f58f16b5a664391af794f604e33856ddf5.camel@rong.moe>
	<20261211000300.2073871-3-aambrozewicz@nvidia.com>
	<5e0a9d4aa07680096cc4593a150492f7c79e42dc.camel@rong.moe>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Wed, 23 Dec 2026 22:07:05 +0000
Message-ID: <7ia4bj6b7it2.fsf@castle.c.googlers.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Rong Zhang <i@rong.moe> writes:

> Hi Adrian,
>
> On Fri, 2026-12-11 at 01:03 +0100, Adrian Ambrozewicz wrote:
>> Hi Rong,
>> 
>> On Fri, Dec 11, 2026 at 02:37:31AM +0800, Rong Zhang wrote:
>> > Usually cleanness is preferred over backportability, as it's always
>> > possible to submit a dedicated backport patch afterward. Thus, I'd
>> > suggest adding a v6.5+ version constraint to PATCH 4 with a comment
>> > separated by `---' stating that it will be backported to v6.1 in a
>> > dedicated patch.
>> 
>> Thanks. I don't think a version limit is needed, because the build
>> failure Sashiko predicts does not happen: cleanup.h and guard(mutex)
>> have been backported to the older stable trees. include/linux/mutex.h
>> has DEFINE_GUARD(mutex, ...) at line 228 in v5.10.276 and at line 250
>> in v5.15.227 and v6.1.194. With patches 3 and 4 cherry-picked in that
>> order, drivers/leds/led-class-multicolor.o builds without warnings on
>> all three.
>
> Thanks for the clarification. So LTS kernels seem to have backported the
> cleanup helpers. I personally don't use LTS kernels at all so I didn't
> verify that myself.
>
> +CC Roman, the Sashiko list
>
> Apparently Sashiko threw false positives on backportability without
> correct verification. Perhaps it only checked the commits reachable in
> mainline but not the ones in the stable tree?

Good call, I implemented something, will roll out soon. Let me know if
you'll see the problem again in the future.

Thanks,
Roman
