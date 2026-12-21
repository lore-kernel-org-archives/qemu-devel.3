Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7390A606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J85TqbLk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkc-00035T-HM; Mon, 21 Dec 2026 06:40:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkX-0002vn-Et
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkV-0000Lh-SI
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853215;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4Ry3DgXSNwCm1eCf9T8mdSsWosbMEN3J8bYTosiwVdI=;
 b=J85TqbLkiF1etI3YagMoXZ65Z+Kjk0CaV3suc7Nplpn2Rayj+kPezA7oHOMfWSTc6m+dzE
 XP0Aht8P1V5G3waz048pmilmdVTLxbU8IeOVjS+rs19FLwvSRwBwvRResXE4141Q8E8g/2
 SMqrPigVwLfSFaW6t6E1CK01nlKQxag=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-90-TxTZldrMN8aYy6vnlFbhqQ-1; Mon,
 21 Dec 2026 11:40:13 +0000
X-MC-Unique: TxTZldrMN8aYy6vnlFbhqQ-1
X-Mimecast-MFC-AGG-ID: TxTZldrMN8aYy6vnlFbhqQ_1797853213
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EF39C1800353
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:12 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3D87718004F8; Mon, 21 Dec 2026 11:40:11 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 19/27] accel/qtest: declare qtest accelerator as secure
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-20-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-20-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315052.2414377.3531468469820323580.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=540;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=YO89STNqkRQQmulYAGk/K2dye0TDhHiRFlTzPCl1ZDI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/iTQxWmxePyInGA8p73k3tnKXixWsRUf9OT
 8S965nW5tmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5T/sD/0TmvBRG0ASEnuXjQa2psoQ9JkTNSlk7Et+IlK7Bu87tIfotl3jFJUWRkINubaCPWEvlWz
 wCCP1Jif8BKkAbvuv5CxtVZxf2PGfQeTK1DARkFFcmXP/oMz1h7RGAPPvHzSeVI8W+XayY42KiL
 pB1UYvaCyPLKiRYHlUQkGBA/+jaJJezGTjGoI7Iuh87LrBQKCEXtgV1MpElolW4nziT3qcL8rt9
 OHqMcKh5s4C41YcVBXFlBob6SKZ1RxeuT/Pl+BurdEcF/Wg1p3qDPDMqi2+tAxPfgS/ZNY0VRiI
 kQzoIt45e6RXdquU5gKuD/g3mWxIwkQr8Jry2N7k6G2kbl43oLgpoxYIR95+6m3dKLGnDgJ9uGi
 PXHRPxeFCLe/baR3Kp1nha3clsUnhDV0FjxLg17l/9e5qnhfK+XqFlMzeKmGxm8FDXCtojSdPWM
 BEKqs4OGCJvw5qPrvh2sAv5PPonLrC4HLXqwaztLXkxZ/5fZlN3WmyQToH3inwbtyhjta6mLUcE
 p7ep5eCT1bdrq0SIPQXPK1RhBAcba1DyNKAGP4cmDY6W5km2agKFM/24T6haYx6I6R5RYmGQ0l+
 4AYCQS+TkSt3/Pl/YkBAAJMrtXPKgPE7BdbuDR3qEf2tMJVoEbmIpBPMaQu7FsQnmzFLOXoBitT
 dpqYYL1ux1bJqTg==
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

On Fri, 18 Dec 2026 11:16:56 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> The qtest accelerator cannot run any real guest workload, and is
> thus secure inherantly against malicious guest workloads.
> 
> Marking it secure will allow us to validate security flagging of
> machine type built-in devices in qom-test, and won't create any
> CVE load since there is no exploitable guest path.
> 
> [...]

Acked-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


