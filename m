Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364991;
	b=owGhAAJEVHqJuj89qQr9mevWG8iq/IGO4UAZ/FEdMKibz+zMac03/uu0Yi6tcIsCQgL9
	 I7unkfZY0LHh0KXTMPqmoudDB1itevHp+DyZeV66VwiBBkx5L/+/CyAM7vxnEaJ59SOJb
	 tNdv2YJhtu3qng/2vM0hWINUSYg5HZGGigAfC+IkDIbSy/HQnRDHAYkrUQm6rIUjCVP6T
	 RI+qD2Ue6WaWCvm7CA0PmBVkodiaFsEBEJwD8SDighp9/b6L9VJ6GGnebpE2oEElbf1Wx
	 jU4Hqv1l0gWAKUIRf+7LZkLjXj8/6Xgl44C8b6OpeNHlL8h5dbQID04NdaGxxgm1YKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364991;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BS/4wTFG+ewhl90q++WFI0uPC3e7YzVDQvr6aph+4Zc=;
	b=jf3MFM3mx5IpnJ05oOvkjtlGO0rxAuRmMXewt12zACNmyaqJtMqjwD9AwX/5N3KcgtY7
	 nf1+vbch8Po5lobw1RYc4zkVfKsG92h73fBGcSVDX42qYXjNPEjtCckMIXwMwWN8RWT2E
	 INYErx6VFGePSxySAjjlTeDGd3nF7y1g9NHlv+GHN6AOninmoN1FwbHVAN0sYnDYlMHBl
	 hsXGZoV0FZdmBHv5vTDg5aJZUZIjUwOzw4YqN8Va/2O9RtuzZ0/DGu3pxhO27FvVD2Cx7
	 On5E7zAeXCaTdG82woO1+HP8TQr+X1Ligy8r7azod6VUjFYQ8rmCJ85RKfK/lP6pmMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Irz+Xbqk;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6E0606A31A;
	Sun, 27 Dec 2026 09:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Irz+Xbqk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798364990; x=1829900990;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BS/4wTFG+ewhl90q++WFI0uPC3e7YzVDQvr6aph+4Zc=;
  b=Irz+Xbqk8kD1Q+B22cCYBmWr/tWcO9mLyMz9NHPgRlP/XMB7U3DmuG2N
   Eu0X5mF0qC1mi2BzUVku6mGluOmodq6BPF91shCivRKrYQzsBZby2Bnb0
   nnJUhKLeviqhtS4VGZLDP/BbFiwu0eY9ocNGR1dwf2X09MHDLn3tYBxOR
   bK8eskukC+bM/spXsDvK8CJaEj+CTPD2RGsWFWKfXSN08D0544XTouiF8
   g06EqOl+n9vCbdiieyeNciVU+ZSBfZ5JkTRvtx3JP74ohdUswt0aCymUM
   VT65O783nWpZ3kZxiCi8wcZTRHn1NWIC4ykpmz9coePxhaVowIiq42CP3
   g==;
X-CSE-ConnectionGUID: 1ICGO9mSQv27xt/epEBDPw==
X-CSE-MsgGUID: JLY5JbdwR8agvCw0bfIq7A==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7354052"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7354052"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 01:49:49 -0800
X-CSE-ConnectionGUID: b/tKFdd9Q5C+zYctK3aAIA==
X-CSE-MsgGUID: ZeaSPSFoQI2RL1LrvT/ENQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="19904168"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 27 Dec 2026 01:49:48 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhksr-000000003KZ-3LiH;
	Sun, 27 Dec 2026 09:49:45 +0000
Date: Sun, 27 Dec 2026 10:49:26 +0100
From: kernel test robot <lkp@intel.com>
To: Gabriel Aguiar <gabrielaguiar96@gmail.com>,
	Guillaume Casal <guillaume.casal.42@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - support the trigger motors of Xbox One
 controllers
Message-ID: <20261227104707.ExAjZ8Qj-lkp@intel.com>
References: <20261226-ff-trigger-rumble-xpad-1@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226-ff-trigger-rumble-xpad-1@gmail.com>

Hi Gabriel,

kernel test robot noticed the following build errors:

[auto build test ERROR on dtor-input/next]
[also build test ERROR on dtor-input/for-linus linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Gabriel-Aguiar/Input-xpad-support-the-trigger-motors-of-Xbox-One-controllers/20261226-201304
base:   https://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git next
patch link:    https://lore.kernel.org/r/20261226-ff-trigger-rumble-xpad-1%40gmail.com
patch subject: [PATCH] Input: xpad - support the trigger motors of Xbox One controllers
config: i386-randconfig-2103-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227104707.ExAjZ8Qj-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227104707.ExAjZ8Qj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227104707.ExAjZ8Qj-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/input/joystick/xpad.c:1561:7: error: use of undeclared identifier 'FF_TRIGGER_RUMBLE'
    1561 |         case FF_TRIGGER_RUMBLE:
         |              ^~~~~~~~~~~~~~~~~
   drivers/input/joystick/xpad.c:1625:23: error: use of undeclared identifier 'FF_TRIGGER_RUMBLE'
    1625 |                 if (effect->type == FF_TRIGGER_RUMBLE) {
         |                                     ^~~~~~~~~~~~~~~~~
>> drivers/input/joystick/xpad.c:1626:32: error: no member named 'trigger_rumble' in 'union ff_effect::(unnamed at include/uapi/linux/input.h:480:2)'
    1626 |                         packet->data[6] = effect->u.trigger_rumble.left_magnitude / 512;
         |                                           ~~~~~~~~~ ^
   drivers/input/joystick/xpad.c:1627:32: error: no member named 'trigger_rumble' in 'union ff_effect::(unnamed at include/uapi/linux/input.h:480:2)'
    1627 |                         packet->data[7] = effect->u.trigger_rumble.right_magnitude / 512;
         |                                           ~~~~~~~~~ ^
   drivers/input/joystick/xpad.c:1656:42: error: use of undeclared identifier 'FF_TRIGGER_RUMBLE'
    1656 |                 input_set_capability(xpad->dev, EV_FF, FF_TRIGGER_RUMBLE);
         |                                                        ^~~~~~~~~~~~~~~~~
   5 errors generated.


vim +/FF_TRIGGER_RUMBLE +1561 drivers/input/joystick/xpad.c

  1546	
  1547	#ifdef CONFIG_JOYSTICK_XPAD_FF
  1548	static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect *effect)
  1549	{
  1550		struct usb_xpad *xpad = input_get_drvdata(dev);
  1551		struct xpad_output_packet *packet = &xpad->out_packets[XPAD_OUT_FF_IDX];
  1552		__u16 strong = 0;
  1553		__u16 weak = 0;
  1554	
  1555		switch (effect->type) {
  1556		case FF_RUMBLE:
  1557			strong = effect->u.rumble.strong_magnitude;
  1558			weak = effect->u.rumble.weak_magnitude;
  1559			break;
  1560	
> 1561		case FF_TRIGGER_RUMBLE:
  1562			if (xpad->xtype != XTYPE_XBOXONE)
  1563				return 0;
  1564			break;
  1565	
  1566		default:
  1567			return 0;
  1568		}
  1569	
  1570		guard(spinlock_irqsave)(&xpad->odata_lock);
  1571	
  1572		switch (xpad->xtype) {
  1573		case XTYPE_XBOX:
  1574			packet->data[0] = 0x00;
  1575			packet->data[1] = 0x06;
  1576			packet->data[2] = 0x00;
  1577			packet->data[3] = strong / 256;	/* left actuator */
  1578			packet->data[4] = 0x00;
  1579			packet->data[5] = weak / 256;	/* right actuator */
  1580			packet->len = 6;
  1581			packet->pending = true;
  1582			break;
  1583	
  1584		case XTYPE_XBOX360:
  1585			packet->data[0] = 0x00;
  1586			packet->data[1] = 0x08;
  1587			packet->data[2] = 0x00;
  1588			packet->data[3] = strong / 256;  /* left actuator? */
  1589			packet->data[4] = weak / 256;	/* right actuator? */
  1590			packet->data[5] = 0x00;
  1591			packet->data[6] = 0x00;
  1592			packet->data[7] = 0x00;
  1593			packet->len = 8;
  1594			packet->pending = true;
  1595			break;
  1596	
  1597		case XTYPE_XBOX360W:
  1598			packet->data[0] = 0x00;
  1599			packet->data[1] = 0x01;
  1600			packet->data[2] = 0x0F;
  1601			packet->data[3] = 0xC0;
  1602			packet->data[4] = 0x00;
  1603			packet->data[5] = strong / 256;
  1604			packet->data[6] = weak / 256;
  1605			packet->data[7] = 0x00;
  1606			packet->data[8] = 0x00;
  1607			packet->data[9] = 0x00;
  1608			packet->data[10] = 0x00;
  1609			packet->data[11] = 0x00;
  1610			packet->len = 12;
  1611			packet->pending = true;
  1612			break;
  1613	
  1614		case XTYPE_XBOXONE:
  1615			packet->data[0] = GIP_CMD_RUMBLE; /* activate rumble */
  1616			packet->data[1] = 0x00;
  1617			packet->data[2] = xpad->odata_serial++;
  1618			packet->data[3] = GIP_PL_LEN(9);
  1619			packet->data[4] = 0x00;
  1620			packet->data[5] = GIP_MOTOR_ALL;
  1621			/*
  1622			 * The packet sets all motors, but an effect only has the main
  1623			 * ones or the triggers: keep the last values of the others.
  1624			 */
  1625			if (effect->type == FF_TRIGGER_RUMBLE) {
> 1626				packet->data[6] = effect->u.trigger_rumble.left_magnitude / 512;
  1627				packet->data[7] = effect->u.trigger_rumble.right_magnitude / 512;
  1628			} else {
  1629				packet->data[8] = strong / 512;	/* left actuator */
  1630				packet->data[9] = weak / 512;	/* right actuator */
  1631			}
  1632			packet->data[10] = 0xFF; /* on period */
  1633			packet->data[11] = 0x00; /* off period */
  1634			packet->data[12] = 0xFF; /* repeat count */
  1635			packet->len = 13;
  1636			packet->pending = true;
  1637			break;
  1638	
  1639		default:
  1640			dev_dbg(&xpad->dev->dev,
  1641				"%s - rumble command sent to unsupported xpad type: %d\n",
  1642				__func__, xpad->xtype);
  1643			return -EINVAL;
  1644		}
  1645	
  1646		return xpad_try_sending_next_out_packet(xpad);
  1647	}
  1648	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
