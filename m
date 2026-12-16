Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434067;
	b=s5paKOnD53rpFoifV8FSKD0LEShxHNHNMRSHeosp2rRFb8Jm1t8bgv719ozf/ImIHBhY
	 FW6CCMdljoivrdwvRMl01+sjNiAWRIZnRU03ojmvZTSKPl+FD8tjKYMkNi/nxI6PskI7Q
	 96T/er2fXLDagO5H+BoWdF3hJ+W1SdP/4mgIIU4Ufa6MfKMgpkLE0BfXFgJuTb6o7XqMl
	 H85QKnk1ygx3umLqzfMqVhbvIwUsJ4LOIcpxmw+YOK0K1+o+pAp70wCIiS6iVxL6dJHla
	 KsBQvquQKhsdewuPFiUTQdq/3mRrkS4R4jyXxVx+oY7dxUfjxuJWpLwrp+9St7fpyaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434067;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=k1NUh7b03kY+/PMpxFED4bRC1sYqop72+TK7SfR+Ptk=;
	b=XQTtXcsEhyY0vl9hgNgznysw20XSm2L8u7DBvfbaMnUxJH921AvCix4DdcnqyTJB1uBz
	 hJUuQFEk0khMwQGiN4BmIs+jeXvuQulqqOqVpEhDPflGNu5G2aGiewPpCw5mz1hqJ1kT8
	 UzqgAPegr9mMFbzVLjqKgyGzt4tZza20ga347Y8h8v2qdVr+CkANNKpnD16sk3qR1cStX
	 g8trI9+hDY0nSss28qPINHcyIKBPPGAmYsXSbVZHDJKxPR7K94RFleY+armxK+j5Hfk4B
	 /FYRqd10lPVcKc5vhy7Uf8rENbX9qEtSyvoRC35O1Ys5Pc44P2dTI/4XZ/RPn/ly/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4kUSzD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D12606A31D;
	Wed, 16 Dec 2026 15:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4kUSzD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15D361F01562;
	Wed, 16 Dec 2026 15:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434066;
	bh=k1NUh7b03kY+/PMpxFED4bRC1sYqop72+TK7SfR+Ptk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=H4kUSzD0oIxqgzXuy8NacVrjrf5hF/kDBQu5YGqg+UHpUJDwRro+6yVZonBv+xD5o
	 u0mFalUuHBNX6D6nXzJK3MgpxZCqPyXwnlZvjb4PUVVwPDo5mTGJtipwTFJwzuDP6P
	 R/4aQ+m/WbfwaUcUy7A0VbBhhq7XgmvhPSLkU0jyf5JyCnwSJUesdZvqVLWtUkFbqn
	 r6I+OgXOV2CKZi0hw2SEVZDlX5xjGKbJyBNWL05TFerB74PWNzgRHIEKVcBv3OSJYb
	 HBMY+je79MZ6znjqUPoBeiHTH3yopMHRq23sCwMR/10ZmaDwGML+vVDEiUECSnbMry
	 N1VS0DbX9NtOA==
Date: Wed, 16 Dec 2026 16:14:23 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: linux-kernel@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>, 
    Peter Hutterer <peter.hutterer@who-t.net>
Subject: Re: [PATCH] HID: hidraw: allow fasync removal on a revoked file
In-Reply-To: <09s521n3-s59n-83rs-p7s1-15p28r6q27s2@xreary.bet>
Message-ID: <q28nsp5r-58ns-6or6-1o89-183s52q37nq3@xreary.bet>
References: <09s521n3-s59n-83rs-p7s1-15p28r6q27s2@xreary.bet>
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

On Tue, 15 Dec 2026, Jiri Kosina wrote:

> From: Jiri Kosina <jkosina@suse.com>
> 
> hidraw_fasync() returns -ENODEV for a revoked list regardless of @on. The 
> VFS calls ->fasync(-1, file, 0) from __fput() to unlink the fasync_struct, 
> so if a file with FASYNC enabled is revoked and then closed, the unlink is 
> skipped, the fasync_struct is leaked, and the list that anchors it is 
> freed by hidraw_release().
> 
> Only refuse new registrations on a revoked file; always allow removal.
> 
> Fixes: b31c9d9dc343 ("HID: hidraw: add HIDIOCREVOKE ioctl")
> Signed-off-by: Jiri Kosina <jkosina@suse.com>

Applied.

-- 
Jiri Kosina
SUSE Labs

