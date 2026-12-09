Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37892606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EpNUcYiH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbEnL-00060R-2w; Wed, 09 Dec 2026 05:21:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbEnJ-0005yO-E0
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:21:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbEnH-0000rh-Q2
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:21:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796811663;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=B72gT/PQ8JRC2wfJ1GNZh/PcoZIIBGi3Z0lBejTQwgQ=;
 b=EpNUcYiHWYVNToutEvULu5ssBlmC4yucxJ7zlzIeXyQCnOj0KVhUph6glFy7jqvWnr2tTm
 sLzNupyPEw7NlCfWP88+tyk6HTtp0Onm3NzItQY391jCLi/0A2Z5kbDt29TFVJpVKBP+sp
 g2uvctIvzyPEtDJ6lmHBs4yIKz9cx8o=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-251-EQOaD8lHMpeIn8kZtiT7OA-1; Wed,
 9 Dec 2026 10:21:00 +0000
X-MC-Unique: EQOaD8lHMpeIn8kZtiT7OA-1
X-Mimecast-MFC-AGG-ID: EQOaD8lHMpeIn8kZtiT7OA_1796811660
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E6D321993DF7; Wed,  9 Dec 2026 10:20:59 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 007403000C16; Wed,  9 Dec 2026 10:20:58 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 1/2] ui/egl-helpers: fix desktop GL readback stride,
 offset, and endianness
From: marcandre.lureau@redhat.com
To: Youyi Xiong <youyixbear@gmail.com>
Cc: qemu-devel@nongnu.org, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
In-Reply-To: <20261207113106.1929-2-youyixbear@gmail.com>
References: <20261207113106.1929-1-youyixbear@gmail.com>
 <20261207113106.1929-2-youyixbear@gmail.com>
Date: Wed, 09 Dec 2026 14:20:54 +0400
Message-Id: <179681165448.1732306.13112459313703835606.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=723;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=eYMTtbOVkw0KcNQb2FNp2sPFaVKRf9s1+PBPPthqvZw=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGSuHxzSEO/Xp7zTiVlBJblcysu4T1ocjw6bDO
 eOUQbnX/tqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkrhwAKCRDa6OEJdZac
 5d56EAC0+Fi8w4UcXELkL2avbC3YAwOfCNfOLxQCPlj8OzCtftUJq5sjBWr/IaAYoStti2zIVhI
 noSpIxcvqkhz5sOpDoxp+zrC/E9Ul0bHhj116g2JngnJXyYrfDRUT8K8yJezHIpEMH0IUc4gQEI
 0s0y8a8IoOHCb/rPjLoue0CH1RBFdZZTOT39LpaFbeomA6cnYrDIjfcPoS1yefBV1++/WddVKyU
 p7aml5bmUYEtEnI9oJWxWart8ob8INiyCnpNamYIAo2XefZzwmHbcq5sIEekNF1OLGtcRFddzcF
 vmY63Pqna/S5SJK4eibw2qd5qWdiLYp9y698vq5r1S6OODDEyeca003mFmL95OPElAd8RIUMd8k
 GycPLdNrGh5u54cyDEv5/rG2DAn9P5oeglltDRCAAtVqyzp9QRuRS6BtRrpQ/K+dK+T9km4XF7l
 8rVF3PEdtHrP0kSsqaWfGSxiy7ATrLOgMkctLY8n7Zrhb3GQHVrEg5KD5D57inkuzmbyUQRv8cA
 XIiWNTjIsZGyQmDrX4fnlZ6st0mnM79F9BUOMu5iTJpTeP78jsSp4tL4kQ+t44OAW1VI0jaGB2f
 m7HQBlEpMy28x0jnZSGAkOlkgZ2BpWA9u8Ugil0chCgziBJVqBaGkRLBQZmyA43tznKQ2PzaqOw
 KohMCa7UGETuzOQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 19:31:05 +0800, Youyi Xiong <youyixbear@gmail.com> wrote:
> Desktop GL framebuffer readback in ui/egl-helpers.c has three issues:
> 
> - egl_fb_read() ignores the destination surface stride and overwrites
>   row padding when stride != width * 4.
> - egl_fb_read_rect() sets GL_PACK_ROW_LENGTH, but only adds x * 4 to
>   the destination pointer without y * stride, writing sub-rectangles
>   starting at row 0.
> - Reading GL_BGRA with GL_UNSIGNED_BYTE produces B,G,R,A bytes, which
>   only matches Pixman's host-endian ARGB layout on little-endian hosts.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


