Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F38D606A336
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OG7Czfrh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkz-0003vH-Kh; Mon, 21 Dec 2026 06:40:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbks-0003m6-Rc
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkr-0002In-90
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853236;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QujePd2GzWDsKsBq8EaK+91aoP9Hp6cgasoh+BtM+b0=;
 b=OG7CzfrhEyze1uMBqwmvlVg3keEmYFTwvUMVsVp/1NZVPy9MlQU4sMQQfPwjDFYdKZ6nA3
 K9olXDZF58MK8jpXAYd/0jT02M4whY7dLLmaB3cioCmoV2K1zk42PZFvvZvrcFnnszTQFc
 1blv9hXcTBQXPNhMAE32t4l0mTQKsNI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-657-Rm4s_4lRNzqQ2-Yx7HDOrA-1; Mon,
 21 Dec 2026 11:40:34 +0000
X-MC-Unique: Rm4s_4lRNzqQ2-Yx7HDOrA-1
X-Mimecast-MFC-AGG-ID: Rm4s_4lRNzqQ2-Yx7HDOrA_1797853233
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AD778180047B
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:33 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 065771956088; Mon, 21 Dec 2026 11:40:32 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 26/27] hw: mark interfaces secure if used from secure
 arm machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-27-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-27-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315058.2414377.7558364593923871039.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=329;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=q93tAm9XqQrd7o95HZRAkctOQJvVh+vALz+/nyFR1bE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/j5yr/06xOtAbqS8Ikli7h9rSd9GO4nFBQ9
 DAcxyr3AVaJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4wAKCRDa6OEJdZac
 5Zo5EACVj22vHWw6SjF6RIgcB2ipfHIaYSWrtlEGMxYD3k+6pr6B4mkt0iQ//VqJHyFasBuIW/X
 oysqA2xphPVNy38Dmy3oWmZAR6ZiqKjfsGK4wiMWvd9PZzVpFvPULWs8tNLZ5Lot8iyUolQ51+T
 BuxW81ZtfkgUOdRxesn+J5Sk+Otu2OyHIiidN0Ftl7A+eIr1xkvJjK+1pfuyXVbYfuJIq2KsuTe
 wZau9M+kQTWUbUFX9392Ea4EoHEal+G8hSoaWJMkWsCnt4EeeXW9YGBXvMMEsk+wlrSOC33B/eh
 J15pGX7PeEv3GbmZTMTX//LKdMFfuS5jTfwFxcPWlCc38LnGnszidSyW1GppGfl+OfAMC0nDM5r
 PoYnETc65ugoe9VIWiwI0XLabx/WzPmyES7vAOzbpzlUpLYtuD/7WHLCBg7UZ0LoUIkdDwusAg6
 kI7+S9zmc2E17fvwBUF2U6exZXRmN7X7FlLIpMyot9xPZGXqGaoeBUfE7bVqkWXDejbBHdLAHAV
 uv4Sxote5p/w+ur3/Kzw6hMoYaKJTM1/jX5bldk/ELDSVstHJ35NoqavGRsRHgM/FEemi0M9kpO
 doRnR/AkK36/KAFnqvHdF49bvaOgeciuH1PqAKFfFx8/INAaGaAd5CQWj94ikXlCNvGvW6VwBhD
 piQuYGsAXepGdjA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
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

On Fri, 18 Dec 2026 11:17:03 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> If a device is declared as secure and it implements an interface
> that interface type should be considered secure too.

Acked-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


