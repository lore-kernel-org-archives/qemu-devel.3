Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD933606A33B
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R14VUQne
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbk9-0002qH-UP; Mon, 21 Dec 2026 06:39:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbk0-0002oO-Hj
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbjz-0005xH-0S
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853182;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=M5in9tpzJA6bMYT1r4ZN3jYQuv7ln7725YOpUQMg7mc=;
 b=R14VUQneh5ysulaKxL21BeAbSB4C4Tu0UXt/3x0DZAG6UCvE9nFAPf2Os4Y8QGYP8RGTf0
 dLCQyfoHfXqZW/VM5LIsgYV5UWTnVvtGz+hDsKBd48w3m/kbCUop8gYv1mJBKGKuAWW629
 0d+aPTqaQ3zcnR4v06kARJigLmu5Dus=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-459-CynG2B3BMsmXTVHlK2IusQ-1; Mon,
 21 Dec 2026 11:39:40 +0000
X-MC-Unique: CynG2B3BMsmXTVHlK2IusQ-1
X-Mimecast-MFC-AGG-ID: CynG2B3BMsmXTVHlK2IusQ_1797853179
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C84AF19560B0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:39 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2215A1801A62; Mon, 21 Dec 2026 11:39:38 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 08/27] system: mark parents of secure objects as secure
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-9-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-9-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315042.2414377.11900477006387957868.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=529;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=of3p7k/+P/pEp2cLFJLdbxmzkzsQrYAgcz4YrDOLV4s=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/h4JVHe24fjThXpCmAeAZNngeI1o4oKxmej
 nXF8BehRyqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4QAKCRDa6OEJdZac
 5YamD/45No2Irtnl+qK746DgmJxF/hyTJh4+A6DIzmNk2NdYKJyn7xwIiDDU1WPB6JvzehM2dqa
 aSWKyiR5xixONTs/JBr8pe1IN2AInXq34QwB4PUjUxuDnsu3Q3xo2/cfbAYOamuRtW6D2s/9Zef
 4FIjPKscBuvMzp2eWEVf5nwTJ0Ki8cET2J/ImuS/jYwctxwHQJ1reKXJZAbCMug5THGtyFN3kLq
 0yD0ITiwBi78ghd1WsFd1PmqmMv/+4Z3Nq3EongiXI3hCQgDTx3LvTtsmGtdqeEnKwFsgQ8tbry
 cM2ahR3jGeXU2Ji0R0RienYjHwL0frh7Zjiyp4Axyb8ZqL/06hkUsJYR5GFHLxBjRP+/FuTkFqt
 LB3tA9qi6h+p00BLCww3xZ/Dw7NBCr41DRX9s4MoyfemyyE827ep9D3NnNumTy0dkNBBNC0UIRG
 aGidRCXWAJhykghXPxUb0Wp83ibt2Wuq/sA5sy9qjoC+L1ZMCbGl571fSKFGQLJLZPM6GaMsRvx
 epafaRIrKQ+zGD/XG113QTgs+KiMrFUG1ra5iB9vEuGnU7/BsdQs/p6NyGaeh4oHfA/AqnFLu9Z
 6zSCr2f/qUo4s0bfhnJVcgEVNsnxrfKgamYpVky7Cs7UcOM4SuI+4xmo8gr7VdBiCamYaMD74/N
 zpQDT10S4lZj7mA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

On Fri, 18 Dec 2026 11:16:45 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> The initial marking of secure objects only considered user
> creatable leaf node classes for accelerators, machines and
> devices.
> 
> Implicitly if a leaf node is declared secure, then all its
> parents must also be considered secure. Make this inference
> explicit by annotating all parents too.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


