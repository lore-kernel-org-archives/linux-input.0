Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125800;
	b=w7fSjwvF8jB5pDRMHkmI60GvHLnj0GlWVDj8Y3veZb3QSjUVrsBa603RoEfc3/c1Qm5j
	 gkkud9mSJ/GKtSfd20KRxYRkp+8iIBvPy2Zbt77tEDHWdcXCT4vXG7m4z16J/FKe7w748
	 Olgq/ukBkJVNRB7M4UJ09uq2xeNDA7r8YMwsmZt6YxvqnWsofgDjZFLVRVTxMtuyQAQxS
	 XtQBHuzMaX3//s2AXi2l0tDEbbgnDsDCJX4AZva3uEpU1inhFAoYhvy57bMbhhwYoncfM
	 yn5UesE38u8mNx7lRuvDb4DIAevqyMY8wUCoaPrVQzzEecx0cueTUiwVNyZxilDi1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125800;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=2MRJd6rEYK6BVgR+4anjEAKollKbo9cv71naWDv9p5E=;
	b=yDFqRer1SUPXYeWY+0hNs9Zci6Mz+Rwrh/z2SCJd7nLE5LjyweOgmrw3ue+1Vn0D9ASw
	 I3JGe0W/uB5rf3wnxrwjiasNMc9d6eIL2GIHJZK6WPtt5lRnQxPq1PRZjMEW/r4MZ0eq9
	 TXtRCznR5HxSwBL+noq83G5B1GvyYe8EGlDgNZCWmA4YobcpkbzNUpQv+tTbZkXUY6e04
	 t/nz8jc1utqyJDv6n5lm9fCEAq7H3+XFF6SpPtIJDyS5Iy+jDGCId9J0uTeynqyHuK+BP
	 v1d/pYfWehRZAvqBwJhKghxshOdWmuIRtKVbuqGUYaRH4K1bhDfttk0INyKsIbUtfGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KqG/ReK7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48491606A320;
	Tue,  1 Dec 2026 11:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqG/ReK7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C951F00893;
	Tue,  1 Dec 2026 11:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125799;
	bh=2MRJd6rEYK6BVgR+4anjEAKollKbo9cv71naWDv9p5E=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KqG/ReK7keEqSVh37hPy1BE9orcbfW6fhMPf0lJ1BgQ0A3OKPPgDJYCpg1QpXJTcs
	 HJZG+ALfWhGQ3f5kzBs3mqZr9SCTk+J/ivJ8UE9fGgD3zVQxC2bKzuSMCqJMgkmcuU
	 B0fSdXvqegbDHjFBavPgi7fpkQdaoWsFKZ/4ZY3bh5Ahd1QSnnGqDihY3eVzHe3Ou2
	 oSQELy4xKyqNMh81ylL/k15niyXmwWqp9e8Cfk5wPg8ptPgFq9Xzgcx6xAfCPdVvuT
	 vYa/FgYCxL+lVUB8VuSUEYO+diO2gcRFTnlCRI/NhyH2Q+hDGRbYgY40Ha7Q+LDB4d
	 eoN+exZrGcCrQ==
Date: Tue, 1 Dec 2026 12:49:56 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Tristan Madani <tristmd@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    bpf@vger.kernel.org, stable@vger.kernel.org, 
    Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH v2] HID: core: fix device cleanup on allocation failure
In-Reply-To: <20261007162808.373024-1-tristmd@gmail.com>
Message-ID: <q38q8orp-sp32-r5nr-4686-9n8r878s5rp4@xreary.bet>
References: <20260904080524.3872926-1-tristmd@gmail.com> <20261007162808.373024-1-tristmd@gmail.com>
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

On Wed, 7 Oct 2026, Tristan Madani wrote:

> From: Tristan Madani <tristan@talencesecurity.com>
> 
> hid_allocate_device() calls hid_destroy_device() in its error path when
> hid_bpf_device_init() fails.  hid_destroy_device() invokes
> hid_bpf_destroy_device(), which calls synchronize_srcu() and
> cleanup_srcu_struct() on the SRCU structure.  However,
> hid_bpf_device_init() returns the result of init_srcu_struct(), so
> when it fails, init_srcu_struct() was called but did not succeed and
> its failure path rolled the SRCU internal pointers back to NULL.
> Dereferencing them causes a general protection fault.
> 
> Use put_device() directly in the error path to release the device
> without invoking SRCU cleanup on the failed state.
> 
> Fixes: 6cd735f0e57a ("HID: bpf: protect HID-BPF prog_list access by a SRCU")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
> 
> Changes since v1:
>   - Updated commit message to clarify that init_srcu_struct() was called
>     but failed (rolled pointers back to NULL), not that it was never called.
>   - Updated code comment to match.
>   Per bpf-ci bot review feedback.
>  drivers/hid/hid-core.c | 6 +++++-

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

