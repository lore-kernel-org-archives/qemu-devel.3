Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B414A606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gdcqFKBC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbk8-0002pT-DD; Mon, 21 Dec 2026 06:39:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbjp-0002mY-7d
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbjn-0004to-A5
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853170;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PMR1J/YBlevhvutpuUfHkF5SyX1bOab+9avDfxhC0xE=;
 b=gdcqFKBCfuhNtAnZVnr+gjwN+o9ZllPSo1NRSnYF2DXgfkkupTaWESubLqqOZ6hbU73nfI
 2MEilEt1cu2IYggcdbcQVUekPV5XReCkD/U71kONXjHAtPBuG+KalUteSmdLhzwzfWlclI
 zgbxCWt4LPVi8MMaRiue7wtbqNgJc2Y=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-433-IP84sRnBNMO1-HNx0AZPZQ-1; Mon,
 21 Dec 2026 11:39:28 +0000
X-MC-Unique: IP84sRnBNMO1-HNx0AZPZQ-1
X-Mimecast-MFC-AGG-ID: IP84sRnBNMO1-HNx0AZPZQ_1797853167
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7DE2F180035C
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:27 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A010530002D6; Mon, 21 Dec 2026 11:39:26 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 04/27] system: print "(secure)" marker for machine
 aliases too
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-5-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-5-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315037.2414377.2624888631285785998.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=364;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=Ng/G0hmaNOLqdPGHi46Z6cPBgs7noJjmhx74ffqwVsw=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/h9/T4h9lHI0RqdAcJcvRccHnAVwc0U6laq
 4gf0DqPiu6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4QAKCRDa6OEJdZac
 5RKDD/9NNbQnFZQAI/1TwFEiIwGTiF0ztfZQlIpst70g7nIm3A40Uu3kr0zlG/R3pY2RPeDQ+e7
 qJl5ltlDx6FS5tEm5KVbwWXMFhO/OyuVBFAu/IbJN1ruOwUygVMr962wC5m/vXINfwHSgl7IlGL
 hcBLtp0KQtINBAZzt3QuShstW2PO/xRV2HX4bSSPSTfUEZSkOTMMEdWFipV8R4jyyq3E4w2Ocyq
 xcqMJ9+ICeE+ErIkR89s+0cRHpTEvomUt9bZol0mdBtayrYeqn14YOkUab1zYgzdX1Yvxs2x1Rv
 UEnQiRsX6t+dnI0pi6CZTr/NbD4o96Jfw09COM6dBG/qnlZ0EUY1DwB65suuW9HD+V4YxrNFho5
 LfGFc4R5/MuYotqDwprwR00cXVGYcKPHbCdgLxjD/4xUiNUn81Mlby9QI5mwUJeQnOk7D0cQoEX
 rAXsuEbGFARUSmmCygGUtSTj4AZ57sGK70zZcSJjUPrjPD9Y+wnWzhO7gkj5AWXOkdkQBZ6KzYW
 dIrHOgcrJCfxSIZR3SQaWqbGucpKyRwgHdsspz+bb9nkkEBUYlO1iF5TGUMJTMYtns8mLlTGHbI
 KrT9Smkzh4WlmUuLy892HlXkruYwAE6x2KHdw0UUxL01PA0tJcn99SFq1BxiqfbC0NKhKuQLbBU
 DmCyYUueYMv+ziA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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

On Fri, 18 Dec 2026 11:16:41 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Although already implied via the alias target, this makes it
> easier for people to identify secure machines by grepping the
> "-machine help" output.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


