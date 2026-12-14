Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288014;
	b=5R7LjnuL+Z2ZteJtSDBQopebrva2Jny/iL1DxoEo8A1GuBtjG39bceRd9XRLMhSm59yy
	 9o5z/2dOrjrHJIIBGuD9Xpi33RB6yOdTO6iPVp+ZXvrtCCf2P7/83v633XX+VUPBYug/5
	 MgNNWi2VEHzTvug78eNPnNiy1JmevCYpOtZx+NtBNgEvtgmpPTGXQnBx5WhQD5IiFK+ru
	 fvYtmMHQVV6rjVp1vqbvxGUbhNJG9FuEtDL7x17K5CYyv24+EMhQyFUbJtQFuoUv5m6ct
	 Tyg05EwlphFNnh48OTL4wjU5WfqTtuVsZchmeJQscE2Iu5dPYXUfdrupwDuOWQGKD5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288014;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=uc7kM/Y8NT2tqwlWu+HvP8E7DfYtkvoWYOuXIBUJaH0=;
	b=IJ5QGPC1+qgkvjPAAgix73pApqTG5Wi/u137MYtVvSts6KNuLxssTyRT3L8XEOWax04t
	 hdseDzFCxkl2Q71L8ze2NfyEuaCdddvHGzfqINx7Lh+J/hN+WUs845DA+Wc++nI8ft44b
	 hbJxQNEpPON/8f2lf8lZ1vIkfHgx+B/4wqSYNg6ALAgBf0c6ZVpc/CTYn3UYyLT19/1Xs
	 7EEN8oCBtb08+likSWqYI3YQkHwgZKCiNXUkUQwbWVhpDyU6r8nLsMQLOS/oCe83aP4Oc
	 mcZB+1EnPwxyHIUOviqERTMFG5acnyhMuwnGUGt6vlnOr59Cz6AmJnNgUKt6jwH8tMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWFdULNC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E15F606A31D;
	Mon, 14 Dec 2026 22:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWFdULNC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43EDF1F00936;
	Mon, 14 Dec 2026 22:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288013;
	bh=uc7kM/Y8NT2tqwlWu+HvP8E7DfYtkvoWYOuXIBUJaH0=;
	h=Date:From:To:cc:Subject;
	b=QWFdULNCvVGU7vtei60ZN2uEh1bxuVMHwSXUvRZJg9o0KsU23N6W28fW6CfiO8htw
	 fRcDolTUbROYZBj3FG5wHGy5u4o1wWKqWUflYy9C4Ni/DzjIkgedTn03Sb2464fYDQ
	 oWt5tQNJeb2bqcAUQergk3HtdGe63uEj2MBSY/X/OxyMXyv+b+IwAQaRGrPaCp/grO
	 S1UVvKSpeqE87+0SKiAJf5s+D8Vd5TxC9ehhCDSF+ni1U32KV10N5tQx2lFqJxqKvf
	 vaDdD5VrTdW33PlK9B3ZfywM0Ae7pR6PkclbQYdsLlJuyWeYFWH48OJt3km87z1dQ3
	 6PKLLE6H+whLg==
Date: Mon, 14 Dec 2026 23:40:11 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-input@vger.kernel.org
Subject: [PATCH RFC] HID: hidraw: don't block on later segments in readv()
Message-ID: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet>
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

From: Jiri Kosina <jkosina@suse.com>

Since cdda2ee22fa5 ("HID: hidraw: convert read to read_iter"), 
hidraw_read() loops over the iovec segments and calls hidraw_read_report() 
for each.

After a segment has been filled, the next call could potentially sleep 
waiting for another report, so a blocking readv() with several segments 
does not return the data it has already consumed until either more input 
arrives, the device is removed or a signal is delivered, which breaks 
userspace expectation.

Once the first segment has been filled, make the remaining ones
non-blocking by setting IOCB_NOWAIT, and return what has been read so
far.

Fixes: cdda2ee22fa5 ("HID: hidraw: convert read to read_iter")
Signed-off-by: Jiri Kosina <jkosina@suse.com>
---
 drivers/hid/hidraw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 1202848bf371..ad4323c50832 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -116,10 +116,12 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
 
 /*
  * One report is returned per read(), and per segment for readv() as the VFS
- * calls ->read() once per segment. Do the same here.
+ * calls ->read() once per segment. Do the same here. Once data has been
+ * returned, don't block waiting for further reports; return what we have.
  */
 static ssize_t hidraw_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	int saved_flags = iocb->ki_flags;
 	ssize_t ret = 0;
 
 	do {
@@ -138,8 +140,11 @@ static ssize_t hidraw_read(struct kiocb *iocb, struct iov_iter *to)
 		iov_iter_advance(to, nr);
 		if (nr != len)
 			break;
+		/* never sleep for the remaining segments */
+		iocb->ki_flags |= IOCB_NOWAIT;
 	} while (iov_iter_count(to));
 
+	iocb->ki_flags = saved_flags;
 	return ret;
 }
 
-- 
Jiri Kosina
SUSE Labs

