Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85414606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QQxdu3+P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkZ-0002wQ-Pb; Mon, 21 Dec 2026 06:40:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkN-0002uN-LE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkK-0007pV-Fw
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853203;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=a2H5L7/qj1vhdQCftt7wJsjDr7TBeHtydmoqgTMU3HE=;
 b=QQxdu3+PgkiCt4k/VHILwCwBXxUaw/Aa+TFsd6XwNSBNKsVb/Lupk/Z8HxIrrzlEEWSSrJ
 3uXwoL0z8SQ11rMAPP0jPDVwuabTqJlqrcCBtdQ98W2gfdPRxgnGAOUKm0CqtD9mqJcqN2
 zKGycHGcOtm1SwxfhuhAeI2XvfchD5g=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-578-hU5sHDLBNzSl6EgAd1EI8w-1; Mon,
 21 Dec 2026 11:40:02 +0000
X-MC-Unique: hU5sHDLBNzSl6EgAd1EI8w-1
X-Mimecast-MFC-AGG-ID: hU5sHDLBNzSl6EgAd1EI8w_1797853201
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 34AC61800495
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:01 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5771C18004F8; Mon, 21 Dec 2026 11:40:00 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 15/27] hw: add 'secure' marker to built-in devices for
 riscv machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-16-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-16-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315050.2414377.12881929195524313205.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=290;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=HkqObZ/PyXtMeMjHbHkkj6z72ISntQz44HPXm5Wf9Vg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/iLkSLUZ7qNHwYkfIz6c6hcXjOtUd1ZMdW2
 MlLC3WhrfuJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5XIgD/9wuYwmZQBMXFm9gHZRzlErMr4MlggH6srz+GQh/Qe8QIbgJyx/CxefrTtEHENEcNOCZkf
 mN6iO1hIixmysqNB7pwWSIRFswKuHSOpOfy1i+yImsXd97DxvJMc+VCKNzqzbsxLTFqzfv9zkaa
 CeIVVarLSDls5PxEEWxifJTJPhjBnzsTWxOAHsA8NCBWfQ0NgPUmieRK+9k1xUKNKd4llHYxOa6
 RNCwrpWxXsFs/SAVx9WwY2jNo60l8Ujcyhlhc9CP6qBYV9mY5WAItbIGhNyQb1T7J5TcjrYihOQ
 mjsIaYlsICW6B+7gVkfqvLQW5ND1mqeooZxgzGcrR/5yB/gOMKD+nMBo5hOQZaxbGrAKRIZU1zP
 KIaZM60AcsTHvMM7OltM/jAHCaib1AUNrkncX3uLgpgTxhOvIHVf0Chkpy4ASVf1BivQTugdxpW
 KFZPL5zkzrUXCrYPQqIltKTXO1A8GPE5garyJy3aBi4XLxyrW0jBGrHH90hgrTXOwgyot32Pt3p
 HUmJrrn73L/EHxSNcz60IXZ28FgL1IhKkUcRnlsbkxaJo+FfthPbQXvs0xKJQW2ka3dF6+f2bvh
 yxyCFiKpAVHiwHon6o0ZrckhOsR0CjxfFU86QDQmwLQ3F08NE2MWC0XdpiaTWs5SBNmOybMl/gd
 98Bhjgl1JN0Z88w==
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

On Fri, 18 Dec 2026 11:16:52 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Mark the devices built-in to the various secure riscv machine
> types as secure.

Acked-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


