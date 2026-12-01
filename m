Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128749;
	b=DqFS+YOY9TcdtY/Lcgs8O8/SZPqVl7rjzuDTXgRPzU3dCsiQJDyUHfFLmZEjni/34Q5K
	 Hy2p/i039C6LJDA7RWFhaEvEDnziWgvjdIbH5INWZc0emV79PdESKjkvdsxXLxGJVU8Wh
	 ptY+O7kFW58botQVSgH90trSKtYH2jm1d1HrFW41+CvKDQMqz51QdBcY/myf9uRkofSw2
	 UyAesHNGV5Bwt2BgAJGMJQzMk6e8MqpDQBrkk56S+9VBa5SPiVC4ndMWWAKkQt26SM0qw
	 Y8sABahOABbjGpglGrO10GvltjskCA3zfkdhM3Dy/+VKboD/c1C8xScEIvaqJWLyJkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128749;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=acth/9fpQ8sRjaX73rx+NXxUQX8A33m1q17PVfPPreg=;
	b=3PTK78f6ZaQ0KvXwA1ku6tytvb96zmSVCnhR/3aro1+0GUJZI8KRsTrpLMAPSvBPwUWZ
	 /nGYJnyjPnapss+JWLebU8Xw0QXqVobVtGS1WtEvw6cddxiJqDKDnYtsKkBQlhN5uOqVy
	 cwGQ8L/B1ngZGP/e+6UIF0Rw0bcNZnfyy2t9LhtUsptEGKEX3EUeD85ypbGKXUxFanQjA
	 Ii+nQl1gk+LVxwFQivBapTIGKy7UUxsRXHUOzz5XAb+vl7BqOe04/3GoiVfEjjdBznWel
	 kNNrTYlue6+Se48pncAMtB/E2j3KapJCbyoHkoDGsZDT5BEcfUYdgx3ahIU32LYVDGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzvdXiMu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E15606A32C
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 12:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzvdXiMu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4ED61F02806;
	Tue,  1 Dec 2026 12:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128749;
	bh=acth/9fpQ8sRjaX73rx+NXxUQX8A33m1q17PVfPPreg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=bzvdXiMurH1+WDyuFDZ6TmcU4O0stJfkkhpNvYk1qkU8eJUkjHG+bVT4ORK/ZkORW
	 LuT7bROmZFk4pqoqDhQnlsSCtIKbxuxsa9yKUcrIxpzXJR/qsBp+AXUc6xLuZrE+Mh
	 UVsT4oSyD79/NwCZPpGHtlGuu9Q8jgtOAINPNLrDhJ6mr9pq36g58ZKFD3ptSOnrQq
	 wTxYpC8tVwzfJ9Zs3bYiXdSn5rwHtAO0qw8yHPqhfU5SP1h0rpZI0JE6IhV/UdWikO
	 ryN/DVbT3fG9lKoAECBNRlSNgsX+1zeTlf0Tic05tu2qfRTDbkamLz0ARZDIteY87Q
	 FjjgBLryFydHQ==
Date: Tue, 1 Dec 2026 13:39:06 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Stefan Strogin <stefan@steils.org>
cc: linux-input@vger.kernel.org, "Derek J . Clark" <derekjohn.clark@gmail.com>, 
    Mark Pearson <mpearson-lenovo@squebb.ca>, 
    Benjamin Tissoires <bentiss@kernel.org>
Subject: Re: [PATCH] HID: lenovo: add support for the X9 mouse side button
In-Reply-To: <20261126045214.49445-1-stefan@steils.org>
Message-ID: <424n0s90-q432-q4n2-8233-q299r5020n5q@xreary.bet>
References: <20261126045214.49445-1-stefan@steils.org>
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

On Thu, 26 Nov 2026, Stefan Strogin wrote:

> Lenovo Multi-Device Wireless Mouse (X9 Edition) has one side button
> which sends events in vendor-specific reports that hid-generic does not
> map to input events.
> The USB receiver and Bluetooth connection use different report formats.
> In both formats, the button state field has different values for short
> and long presses.
> 
> Decode both formats and report short presses as BTN_SIDE and long
> presses as BTN_EXTRA.
> 
> Signed-off-by: Stefan Strogin <stefan@steils.org>

Applied to hid.git#for-7.5/lenovo, thanks.

-- 
Jiri Kosina
SUSE Labs

