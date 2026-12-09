Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3199606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OFLOQko7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGot-0006km-UU; Wed, 09 Dec 2026 07:30:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbGos-0006kH-3b
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:30:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbGoq-0007Uu-Sy
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:30:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796819448;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=C14ynWVMcuRNUzAqFr27lM5FZDAP2qqrxgZMJrTTnQY=;
 b=OFLOQko7/17uG8WFuqgLmoPOBa3c4npWvMLKWd0VkpMgxNB/HE3QnnUsI+sjX4kh/NBf1V
 nE9A0UXKokQetfk56a5hDXZGU7HSmacW/V0fBtvnr7hr2Aqvd4TBmFUL26K+LVHPbsghTS
 +L2WYucNnlA86SclZ+IvfwJ8WWqRfcY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-688-UtjQBD4nPPuFdoKZgyAreg-1; Wed,
 9 Dec 2026 12:30:45 +0000
X-MC-Unique: UtjQBD4nPPuFdoKZgyAreg-1
X-Mimecast-MFC-AGG-ID: UtjQBD4nPPuFdoKZgyAreg_1796819444
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D672A19225D5; Wed,  9 Dec 2026 12:30:43 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E3E4C19560B4; Wed,  9 Dec 2026 12:30:42 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH for-12.0 v3 4/5] target/hexagon: support ELF core dumps
From: marcandre.lureau@redhat.com
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Ani Sinha <anisinha@redhat.com>, Laurent Vivier <laurent@vivier.eu>, 
 Helge Deller <deller@gmx.de>
In-Reply-To: <20261129171509.686114-5-brian.cain@oss.qualcomm.com>
References: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
 <20261129171509.686114-5-brian.cain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:30:28 +0400
Message-Id: <179681942849.1933214.5867787624386946341.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=117;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=C+xf1zws5fbhzCA2wgE0HxDTU2//jznhXe70I/AEDkg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGUnmiPGdDumCeusF0m6OErSFUi7x2VvA8lEzP
 xM/dDISeKqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxlJ5gAKCRDa6OEJdZac
 5fwtD/4rI6ZOOG+5d+mOmk3CGSEqgfOqRBIzE8MpUsU7wK1rlFjUhPRFiRYVDU9NzXEz7actuZU
 /A7lHu+M4qFLI5sLMjmN0iFSHvRUIjOjb4aAzmNxItyLwtIuyq7Q2BZem73NMCLpWb2n/KD+/kv
 vQZqZfzJ1r1YB5mRz2ahsZgzYrV4uXRyKVGgRUuSLoedPEnUV0XdQ5xX+LZXXcB/cSLxu2CpfDs
 fJW7teABBdDi7hWoatJNOTvE5RLfHDpUW+nVtHloHxnbNOrcn0XEt67vGoFxZ1ut9qRYcd0Q7vO
 P8P4MUJh1JlXuh77fU0GuvcCnA6gXR1KdkVHfM7VHmjULQiyFZdI6wXCwvgs5yFRAqs+GJt2604
 yWyJZfT2A5zjaIOFRKqQLnJv84rRCpclGSdVPqmb7IPRSnxqCsqXkL9EHij31MMqC+yoJ1c6qHP
 mPYTCQqDZewo6O1oSmwDOORUqrG+km09ainb0EgI944Lj13Vwp/FTeyBfGXhrHruM6zM46YpFcE
 Cm3Xo1f+JRbRa5bg7NGkTlo4a7PD7HXuUyrvv/i5yYOr1ZLDdiAUBgnSBO0sSIJYsYx3IGoyexY
 gNSX0C3DhZzbN2J1XHbNpSfKcNzLYTd8nIPOfGOSD9fTWQA26pHgVe9mZgKJVk/BkYEL05MBkjm
 vUORmQRK+QJtEgA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


