Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447043;
	b=NYUXTZcX+xThzs1bwSxOGFg5K677nDlwnt1IjRbc0oI+LDoz5oApVCspP0xPgR7AkYjd
	 tgMVp3nn4HFBALu9t+ocw8TgiZ67FFY0sNczIerkrLRWntRBDONd8kLKUkwt0m4Cz+wY/
	 IL49WzTsJcAkB6oNzC0Ye277DjvuWe2MxT1bqghG3bVXh5bN2ZjjixKHiF/ZMlwoN0I5P
	 ateJgKjOz22c/iWci7/blxaIqe28CnNKCuLStP1oDMSSfPvBURei6X8aNAgODZtWzdBqR
	 C/jefG5KbSh1p6/XLt/3DumuG3SMeJb0hiwf/bOSAoJx4PIRfjwJunNFCm4knuOr+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XiP4jPBZGt7dsewqbw6mnaJP7RdH4t0NMY7TXQ1kCYA=;
	b=4PJNBeNJBibwJfLpk0b9j99pI7KhMHovVcUdlEzX2XSKHF9EbyKByhjD88TXFBC0F9Wx
	 xQ9KXtHGOCfw8o178/L7x/n/9qG5QcC6qP+NXhGIdfIg0stmShJ3kGdlHU3qe+yluqTwo
	 hHOvpTz3EiOaUShOH+0SHOfSVlk7Rd9nF8Gfpd9S4bvWIOtnBAYH7kGwAhYnzIj1gbAdL
	 G2JhQTDfwIN4oJgteyqwA0LdZSKlhC9XsPM8jPmiTWZLNSr8CMcLlBzLwkMzoNWieDHhl
	 t4QPD9e5hyOG+lj3a0vh9jnHddIs5q1meSNa9F4JRbMZn8Fb5mXmLwV9MZqSj46ayMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOzdwrQY;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBD2606A334
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBD2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOzdwrQY
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1913286c88.0
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 10:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447042; x=1798051842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XiP4jPBZGt7dsewqbw6mnaJP7RdH4t0NMY7TXQ1kCYA=;
        b=jOzdwrQYwRrQAuq2X90joKJrXt6IFX2CXF4DhVxYtG/kD/nlyfcnb/bTFELjRVifc5
         HsasFf7lDQyciPHaEYLB+9Cf7U5604yuYL1aUnQyiq4+nV5/LCsSwuQhDxRfx6G55QSk
         c6f2QX9mtJjs2WHZ+2CLdu9Cc5Iivr2IEcgbDGYlJH1mgMR7DARnLgFa6T6sHf3U5s30
         6P2APVM0U9rLgpEisTT3xJRKwLSF0VJocOhdgqcqhJoQcZu80YFYeHA4hZCgao9M0oCe
         XUnHdj+8zVtYT1+YXFLRKtmFEzDLjrCqNjeneEaWdDGZWv62Ldvl0mqMcI8C+icxwdAU
         Pnjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447042; x=1798051842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XiP4jPBZGt7dsewqbw6mnaJP7RdH4t0NMY7TXQ1kCYA=;
        b=leD0vWsiq54ISu7Uws3yovj/EkXCxOGjYKJIK3P+xiGYy/OzmkgZeLCdHBeL1JAYNZ
         mMesCdIA9nKHXxpO822M2VY+gs/X/un/WgTtH5mDI3U8ARAMDCOwpSO7vsrWGvTD04hS
         kjIxDNc21bSJsJzwwB55Yx/VBqeGcOjhVKl9TpJ3EfOFilAZkrUwglQsCTh/Gu0tGlVu
         UEY4qSSNopBQSBKH0OX5uyLZyyqLsaiASrlUNrYgQk3Cd+8TYoofAApxJYb22VUptKDc
         ZxQIoy5hCCVjofW+E1qkTftpAc4GUmJLu0qcAsUfVUa24dSSHRUJXbmjwc1hdiXo97Xs
         roUQ==
X-Gm-Message-State: AB4q+uF8wOJRa5TdhGniehqglmyEpZmhPmEegrvm0zHp6a4ObnVM2xJ6
	0dcdYuGGWYzU/Fml7w9EW0U/mFYQCN7IQtOqGGQ9adn5t8KLxpYcxKAH
X-Gm-Gg: AZFdTZfKKsqCbZCPpwG4n8L/QsC+1f0p2uFyEgk/SPPdqhziEFSIS94jNteTSbEkKTa
	qT4XAg4m2U5vzWDJfWX5T3knlnDoptuFPqH6KfwEs3pYXZu5XYgAN4V66fPK7uNyDKUOVOyEJnu
	g8PP5xqKGvnIZsQQmxSHYEFxPTy6j72STcdSYIMugMifCIp0tTXE6+jKI8e0w69YOnooAAEGPAp
	yXXh58spIcogTGN4xfZstR81+bbKSR5jB7HnG2R6e/ua81kEv1ILGMZy7MUXOMrSKfcqZ/sJk0t
	1KcnzLk1shNTiYdDU8a9DfO17IEWq2Rmqf7uNfgFzFSqBl+8GQpxnzD5MveXb75YP2SLII6Nqzn
	/ktSt3PisW8Wiw3IM84z1r5JfWvxHUM7RtiESE0DbqvMXbCqOtQuDKtOQghYqUEovhqODJI0Ixp
	x61Hu0ujhWgIQRA86F6A67H0amZH9BVXIa4SFqYKyUQz7SsFud+uo2aObKHl82Khf6I66X1vhK8
	rjEtEfp2SDctxMNxQePc8CDWQQ9jO5w0Wek0vnUoajm1fJdBOL3P6bQOJ8ciBc4KWxvdbZfmdr/
	QyWygr0+FQTQTExuxJ+ehnTKMzP5TEKSVrgTV/HfHYvKSTWZquFPya4ndPpK6UFYBhcfU0a/+tR
	OnQ1LGp9za4CDbfPLYxB+CZqdCcFxvu8OkgIbvAv3hVqrGIpFDY4=
X-Received: by 2002:a05:7300:b50d:b0:376:b957:bfb with SMTP id 5a478bee46e88-38a542d910dmr4783577eec.17.1797447041856;
        Wed, 16 Dec 2026 10:50:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:40 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 2/6] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Wed, 16 Dec 2026 10:50:32 -0800
Message-ID: <20261216185036.4054918-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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

mcu_property_out() marks an orphan reply whenever the command returns an
error. A reply that arrives with an error status from the MCU has
already been consumed. Marking it as an orphan makes the next command
wait 25 ms for a reply that will never arrive.

Mark an orphan only when the wait expired or was interrupted. That is
the case where a reply can still land after the completion has been
reinitialised.

Fixes: 6224755416e627badf69b330afec9ac6b85e5098 ("HID: hid-lenovo-go-s: Bound stale reply window before reusing send_cmd_complete")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index e77c55fb22dd..612f994d9ecd 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -463,6 +463,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	unsigned char *dmabuf __free(kfree) = NULL;
 	u8 header[] = { command, index };
 	size_t header_size = ARRAY_SIZE(header);
+	long t_remaining;
 	int timeout, ret;
 
 	if (!drvdata)
@@ -506,14 +507,14 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	/* PL_TEST commands can take longer because they go out to another device */
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
-	ret = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
-							msecs_to_jiffies(timeout));
-	ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
+								msecs_to_jiffies(timeout));
+	if (t_remaining > 0)
+		return drvdata->cmd_status;
 
-	if (ret)
-		drvdata->orphan_ack_pending = true;
+	drvdata->orphan_ack_pending = true;
 
-	return ret;
+	return t_remaining ?: -EBUSY;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
-- 
2.56.1

