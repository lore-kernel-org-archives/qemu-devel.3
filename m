Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5EA606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A6UAdT8y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkI-0002tW-O4; Mon, 21 Dec 2026 06:40:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkG-0002sk-9d
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkE-0007NS-V0
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853198;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PdF6bAO2kizn4ArSO1QiJkengexogCU8sPYf86s8Avc=;
 b=A6UAdT8yz2mBMkQuuzx1sIH35/MsBfux9DY+0jDhW+oJEvpODPqZPwpjVQXQ1ZSVPUjs5H
 PK5l1mDkXd2VpA6q1WfoC97kkWjQpns4f0AGpC+rUA/lKQYG4LUph9auqLUfR+OyAE/tPH
 lTELeq3Q57xCsGlvo6or6Y8xnUGe9ho=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-130-cRBtVRr1OiqeupFU7N5XXw-1; Mon,
 21 Dec 2026 11:39:56 +0000
X-MC-Unique: cRBtVRr1OiqeupFU7N5XXw-1
X-Mimecast-MFC-AGG-ID: cRBtVRr1OiqeupFU7N5XXw_1797853195
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4CE0E1956043
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:55 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7DD991800BFC; Mon, 21 Dec 2026 11:39:54 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 13/27] hw: add 'secure' marker to built-in devices for
 arm machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-14-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-14-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315047.2414377.15690949744753439933.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=291;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=ltdBZ0GX4CR6056Nk26VF7SDbPW1/vmCBLe9r5tnEww=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/i8D7sy+uqEfr9QeWG9CbtUB2hViJAarQCt
 m+m8rB1o7OJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5XLpD/43L8BT8z6FCjD1uz+42OyLDMVdXxm1VZPoPoqbRv+NCwkDq7yOfd5PbyzTyJ21m2DX8z4
 F66MZnUx5fJxR/ZPf+VoNljuoZjHG4I/synOl9o0yEkOiLh3ET0fFaps2k961JImFQtgkm6OY/3
 Jh3ccQuDcJjlt5J38DQec7JoZRUXUTFfO9gmTAv+pYeQLbgfVCSBfZmr5djwxmCqMjNnz1DMj2p
 2r1LP1ZzPiRPmlHjs7cVtxPJAaS8TUzq2NnoyFtOdRSvyLTYmk2dCTt3ANXduGc0Gv89C8iBl24
 8qhfGWB8twfm1IqmSljhB8Eobe65KcDoUY1Qo3Fj8/2+rpAtlJ/W5orNe/4YE94lT4/QBPY5vvL
 91TOuLFtNW6bCwCLkgAlTHXyWB3SdJ4wpe9bRJ9vPrQ+3mzlQep8FoIWQhaYhVaUE0kpPoZjTzT
 x+wm/mF4fMpm/YHgZcl6mjvXp5bphQTWFf89Hmay/hrFtcjYeXbQZmnISkRQHtv1AIijzjh6mOS
 vLOEBC1iaFLLXxvEPhtXssKJMvJ02laVUYbnA8xklLd7H/dZ07zszhAQ6Wu0icEh33eE/L7TWtP
 G+ygpD1g0kJcSXfP/8w5D0Xrx06kp0c+Z0b/DjwfRmsy9F8GVC9qkY/LIvtsy28BKwjWUSrkVRc
 opzSUSqjckevS3w==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:16:50 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Mark the devices built-in to the various secure arm machine
> types as secure.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


