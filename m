Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A375606A33C
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NnE01i75
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkc-00036v-SB; Mon, 21 Dec 2026 06:40:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkU-0002vA-Vq
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkT-00007D-Cx
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853212;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=GEttpGtbbYa3qjh5DP5DXEuD2v00urwcyeVQHEs7lb0=;
 b=NnE01i75gdLGb9dNcWnRvyMfG+TmnKSEXODafAmSo/BpneklIeg4WPIhqVruGx032aYxyX
 av7fiwj9N+z5/TepYWWFhto3p3/dMsvT2169cPQMZtQMtbTcjP8Azs4AP+1vSfohEfZ4Ll
 DPBbHD3ydQC2KxgJw3M2M39INWtQ7JY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-403-wN92ThicM9ucsLPLHr4UrA-1; Mon,
 21 Dec 2026 11:40:10 +0000
X-MC-Unique: wN92ThicM9ucsLPLHr4UrA-1
X-Mimecast-MFC-AGG-ID: wN92ThicM9ucsLPLHr4UrA_1797853209
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CA41E1956096
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:09 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2450B18004FF; Mon, 21 Dec 2026 11:40:08 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 18/27] tests/qtest: pass full MachineInfo when
 iterating machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-19-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-19-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315052.2414377.1859161729314116037.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=426;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=P0uU35tQZ/Q9FvAsqZUDjKJTRr7II5TO+MDlN9L+ZZg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/ilKgR9n0cTIxui3zchLwEggegFP8zxFO9G
 b/lGFPlixuJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5V0mD/9b3PFYIEv8HnP9KB1erUCyZ8M7bxwvfQTZISG+kEk30z15QgOmk3+S+HghVcnnlMloSCM
 uUMQWA43LDFFZLV2fr8KOhjhribcAJGzJ+/ubuXRSFeouPS+ZDdT4nHGmcKsT1ZBZu5PZ0y1Yi3
 SXzZB2YWqLMBsj8FVlI/d2PJ2Q9Dw/emgahnxqAWQXLsrWvqyNxV4YIJBGaQTgHTFY2I56/923K
 ny3jZVrWpaQzBlK/kcFduz1hYzBSO7nUfMC/UxHfmj+KJgpMym6U+NdqQAoL+MOa1RQS0Tj0gBY
 QrkgCijLHqvb35XWkyGLpQnlGVi4L7MEyXlCDudXx3rHI7FKl23necBdKUt/RDh3lFnmRSHEda0
 Sigo1aio/S4qWNpy/JhgVsuSKhyHDV199VEw8DXepuvufDvMxs98kkm+FZdAPMcDOGcy70efuPh
 /ypXFN4BcNmPEOQEUq1nmKfUEqyanxZAC04QoVvHg5csRQI9DpVf1UjIWGq3G1UPtbb8/UUndEW
 J/jax0lxiI0npK9k86GrW7yoW06cYh5xFzlMeccBbZdArMuHKW8+quwmHtQmgzyl6f//A2LfEF6
 8krzrV3jR9dGu74ILdxSfvUuRwWXBgWQYp1VNmuWBDA5Bc2GrlbWAFELTwxwKjYd0If8GWNYKBO
 BBv1IYVK4fP1b0A==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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

On Fri, 18 Dec 2026 11:16:55 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Currently the callbacks used with qtest_cb_for_every_machine
> only need the machine name, but this will change in a future
> commit. Pass the full MachineInfo struct since the caller has
> it readily available.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


