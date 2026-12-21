Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340F7606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iIwzi2zL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbk8-0002pU-DX; Mon, 21 Dec 2026 06:39:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbjv-0002nG-OG
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbju-0005TD-9K
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853176;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vQoHeJwXcNOYKxchmTqC3VD1/LgGZGt5sSLEP+9W44k=;
 b=iIwzi2zLVk0Z+dGftJkT/TrLR92/bN3v95bXKL266I8W2EG5+QyxWdiE9vu2q6xmnFbnDm
 BCqO/BQkFXRGBiLfGlvR1eAlYqkh5Dd8XOgbM3pLP1ZHLwknxsFfqxDCO7/y6wFpejytpl
 e1piJuEa7QQVTz5zjZh060RGW7pBFaU=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-76-XiXVhjfDOYW2UUS-7FEXOg-1; Mon,
 21 Dec 2026 11:39:34 +0000
X-MC-Unique: XiXVhjfDOYW2UUS-7FEXOg-1
X-Mimecast-MFC-AGG-ID: XiXVhjfDOYW2UUS-7FEXOg_1797853173
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C4305195608E
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:33 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 1D5CC1800562; Mon, 21 Dec 2026 11:39:32 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 06/27] target/i386: mark CPU models as secure
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-7-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-7-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315038.2414377.17967252785450391653.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=446;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=eK4JxHMZGqfdYdhi0Oju+/lh4x2q+YezDxJySE4olog=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/hE25EflRLSu/mHOGrBK4eiDidP6fdNPJEU
 oqYwo5KGZuJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4QAKCRDa6OEJdZac
 5SbCEACVuaRWHL1dLei80f5/uDYg2PjqT2cJBmOVdHitzCkO6ABWiNk9T04IjS+WBWCIzpoWv7z
 6T3akvC1ULnkoQAy7UV7imXwRYOk5ThvSoVDUfGrXKefYZGNKEEfKAv3ujTBRU4CzQDyu+9Pa29
 XijELujWgEiNnYJvD2M51tysBqMRp/Kqwu2aXEyupjFe4bSbl3QT6ylSe/+WB4K5G+wHcpMLhqL
 3vxYgbn96GhLH9/9jVGxxZQ8By1AieSCXCw/fWY5ubSeryKUVWzhbQS+uFs1AFpuPTkMEJY7PIq
 zqrseaM931Ww8hAchHOxHelKZLmtoIPv/pKohD6tDhLFM2jgVItixtJR59FJU+G09h4MBFV8x0f
 tl/sJ7jI0EMUC22jXup+ap9M6UZLOUQLGO/Z/xwkEqGLxL0I+mgFtK/NDKvU3X2R4qH+8Vm9k1i
 0FH7JyQBJyjKi93qe7mxWVXIR5Oi3Fmk65EZz+tN9epBSaWuBGJr473z01HM5Rlr3YTCuhbvGGe
 0Twn+lF3ihF5lB+Ttr09FwO5JNSh/0Z1m9mn1GLwCk6Jr9gCgq0+POXSJBr2N5jlCJFCJrylA4r
 Fm692DPeOBqKyIheOEN6MVov9pYypREg8IGI139pW5VFepc+meeR+G3Zk2ePrzfimc7drGv1QQt
 UI6LqtP2RVxda+Q==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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

On Fri, 18 Dec 2026 11:16:43 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Although most platforms only expose CPU models via -cpu, the x86
> target exposes them via -device for the purposes of hotplug. Thus
> CPU models should be marked as secure to permit their usage when
> security checking is enabled.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


