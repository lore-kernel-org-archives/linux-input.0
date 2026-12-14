Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292317;
	b=ReEvEOjeAZa1GYE4veKk97weBRNInuY1T3daXcBnyWzmkt23G/0MjJPWkBOp3BdHz1nC
	 mn0P2Mp8iYS7zPKszIN22cLv3LvTV4fjBYNQmhYCyUuRDs6GBpRukA9FdICLQVX3zT+E4
	 piGjOIKm7oLO8WogHOsrSS+eo49Hrtm8jP2SZZ1PHlwtgLNeyGJ0qrOHpGwqIy/DH99oZ
	 PwFasLWUOrSNLM5eVSy4uuZdLq78BXpIRllp9HlNsEzMkr4hy3OB/hxXkoFry+VZRN5GW
	 tTiCMw1RFXZehPwT+rZLJpZg1TFd8zaQM0NnRm+4PyHLPBy2lSroSpi7daqT2OQYpmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fvkcJfekj9YuOWbyrsSe4lKmS3NKfe7LdMZTJ2F0Z2A=;
	b=TEojuJENVv3828FqI0eJ+/Eau1Ara2V/T+3VLqhsY6LafP5RqeQ+5Lu3pXB4yg+CGptf
	 qehqNPb6jazgsBaMrEqC7vhSIhC0C6nTvvBu6TGcSfaQ/w1IY9xlRi/u4pbES7n8jyMlk
	 IQqLtFSXb+Ba37dDy3WArE4ouksHjJKRF2eGFMCox6FYufymFnslDcSpxWrvK+qMw4e+a
	 YEIoH3Ji5oueNapnqAN/0G44LldY3q/QqtaqJUVqvH/bT13wELZJcIqxnwcee5O7TBD5N
	 Vlj8PaHqAq+8sVGjZ5Z2lA2w0/4gGi+EDYvGVnmvFo6jDZ40k8JN72qRHejI3zCw54w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=l4TNuVHl;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAE2606A31F
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 23:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABAE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=l4TNuVHl
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so73744b3a.0
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292316; x=1797897116; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fvkcJfekj9YuOWbyrsSe4lKmS3NKfe7LdMZTJ2F0Z2A=;
        b=l4TNuVHlmbkwOufWKLXOp1VNZH/0CeRxnuOLJGVKHYFCvBp3lx20/WpQz9eQcZaUHz
         sYUojZg8JBpOKGEqbrr+VUS3Q3Ss4k78VdgBaWxI7yAOWWBNADozG0+YwdeXkybOHjS2
         63VpiHs7jLhq/VWRICS/OEaD8ZQ85pN5Xg1Mz1I1Q6BiKPgMze/2mB1na8EaTdeFcLRn
         HbA5Yh0Qo3ClEnf8bL3JR5mbuSO/WJMi2wiG3V5D0ygepqnvm/ULynjKCLnMNiEE5eSn
         PBNp889X2qAFzcAXuAnet0E5nnYvulRtuIKBD/sUNxlPye9VZ788D9qKzo2mFzELpS8g
         1Lvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292316; x=1797897116;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvkcJfekj9YuOWbyrsSe4lKmS3NKfe7LdMZTJ2F0Z2A=;
        b=LmQbxJSbyadZepAHxLmQ5/kUCPXDae+n8EPta7wFkAKpDUa8RKW35eNPwtaLmiUFYD
         v5Rsvt/MxFQx/6atjQcUL2HJzrDjdtDRxULQ0U4yojB0viwGlMCY3cCLfVzz7ARO9+74
         vtm9zQmbkWApjaWCBBEoI8qj3pPcw8XyAfu5WmWcKEd4KH26dxGsqI4evGIAezU1tiWn
         TqznDIki7H8ISGG6ACZNKKuOb5s209XgmDXlURbKFMOyUAlPPtsNa+ovSf28HhoFUM4N
         x9I4tXwTRpegYcnvKjWudDVhS3/8xd92vLv4QmhQMRg7FtdtC+HYN0Q2Ru+2AjfP91O8
         xLNg==
X-Forwarded-Encrypted: i=1; AL+hErHl578DUg0V5z3jJylB7UN0bEK4meoA3j4v/3s7kQKvm5SkcLNFhyAPDBO3RLbTg2Z8xpMtkKLN370jXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcUq2+siUS9Z76Wu/BLQeNOG0Q0o1dE9I7vHq8Ymjq2FARKfw1
	3lwhiGygr64dtuUmP5Xg5JfDrTr7H8ZzhR+IpPaSiL4Xf8ET51AuG7dU/DJvrCMiLOI=
X-Gm-Gg: AZFdTZdYtxiXv2lymC797tJVWJyIOV0XzARV0VXFY4D3b27Kj2gtm3Y5AF4NnnV3/F8
	fAssaep2m/Csxq2B842UJlHNvSWIMkx+xFyrosgmCn5hpGU1kvidm1IDNVVv6gORXZIBY7870KH
	3QqHa9/LWT9rTQXFmY9oidtgF/oV+cyZLcsqDb7vzk7NNop6SX7960qEn1mZRcZbxr5B8NU2l37
	QTEEVFq6AZl1O5eyGEXcf0VokKDd48UGR6CW32PoLDu3wp7tebiNuqIUvbl7cNS4TV7fhyX7xQv
	jhSP8k/crldnkClNLdYhSw59UYBZXS6+X7zoGeEHMZ+5bC2+1fkchA/xFqusGQHqCYflRUBlVf/
	95B1xiIzlnDg4Yt8keE2T2/rrQ1FavTAzGlsGWOaSaQ0M+vWyNri5+7o82RszkONM4wO02mbSaz
	IR3keJuOmcatSQPWukuZDA0pRnqXzxpFKDlYVPpTlI0wteHdUZ15ttP0Hvc0jXHg4N7IG4TFexo
	GBI7UfFRzSrpIobodQY4JU7Y6Gtz60GdVDQoFQe3QEaZoKi3qLzdP2R5uckO5lOEUq4PZRK4dHv
	62zb3z3Aap91zc05xJDLS/pseA1XBdwJmUnjqOddAWQaIoTp85lpk/YKhaPA81ww2QiWV354I5P
	TyILhpI7zDuGExess+rw03qCoT5woS6HggWkMTSGPaizI5vQA
X-Received: by 2002:a05:6a00:b8e:b0:8a0:7dc4:95c0 with SMTP id d2e1a72fcca58-8e9ea4c8a76mr6151947b3a.15.1797292315957;
        Mon, 14 Dec 2026 15:51:55 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef620fd3b9sm119811b3a.48.2026.12.14.15.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:51:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:51:53 -0700
Subject: [PATCH 3/4] HID: uhid: wake readers when devlock is dropped with
 events left
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-nowait-hid-fixes-v1-3-a27ed949ab58@kernel.dk>
References: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
In-Reply-To: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

An IOCB_NOWAIT read fails with -EAGAIN if devlock is held, and poll
doesn't know about the lock. A reader waiting for an edge, like edge
triggered epoll or an io_uring multishot read, then stalls until a new
event is queued. Wake the waitqueue when devlock is dropped with events
left.

Fixes: 24a47d21b1da ("HID: uhid: convert read and write to iter based ops")
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/uhid.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
index 0fba94aa75a5..febff6b4ba46 100644
--- a/drivers/hid/uhid.c
+++ b/drivers/hid/uhid.c
@@ -681,6 +681,14 @@ static int uhid_lock(struct uhid_device *uhid, struct kiocb *iocb)
 	return mutex_lock_interruptible(&uhid->devlock);
 }
 
+/* wake readers that failed the trylock, poll can't see devlock */
+static void uhid_unlock(struct uhid_device *uhid)
+{
+	mutex_unlock(&uhid->devlock);
+	if (uhid->head != uhid->tail)
+		wake_up_interruptible(&uhid->waitq);
+}
+
 /*
  * One event is handled per read() or write(), and readv() and writev() are
  * documented to handle one event per segment. That's what the VFS does for
@@ -761,7 +769,7 @@ static ssize_t uhid_read_event(struct kiocb *iocb, struct iov_iter *to)
 		}
 	}
 
-	mutex_unlock(&uhid->devlock);
+	uhid_unlock(uhid);
 	return ret ? ret : len;
 }
 
@@ -835,7 +843,7 @@ static ssize_t uhid_write_event(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 unlock:
-	mutex_unlock(&uhid->devlock);
+	uhid_unlock(uhid);
 
 	/* return "count" not "len" to not confuse the caller */
 	return ret ? ret : count;

-- 
2.55.0

