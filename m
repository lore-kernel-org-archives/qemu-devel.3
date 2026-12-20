Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA75606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHV1q8cd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfI2p-0001bH-Cg; Sun, 20 Dec 2026 09:37:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xfI2m-0001a8-LD; Sun, 20 Dec 2026 09:37:48 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xfI2l-0003F8-4R; Sun, 20 Dec 2026 09:37:48 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7E15E6010B;
 Sun, 20 Dec 2026 14:37:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6FB11F000D9;
 Sun, 20 Dec 2026 14:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797777465;
 bh=JTGE1U6OXbwkM9dt3CSXNWvRoXIvzZ7NIjzq9vm3kNo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LHV1q8cd2holmHHp7//liqDN4pqnMng7QYEicprl3d9Mh5lkl5s7Whf9glEERnr2b
 5tsaFkx6sksv+Uf8hqiSmmjXToEYU+6H3RMjkzT9DNYxkktLuGXkIgMpHebRlJcF0n
 fZ8eYkG2xiczPS929kIROMmidxUIf7Wo48jxJQzB9eXkyr5nRQlrntCa7FAwHJGjPY
 SG8ARcHPVXCepNutsFu5B4uiAh/H5DeZ19OECxlGA0D/LY7Bh2Z6AHTh0yrlsBaXqu
 L+AZYKgSeFGZi7fGf9+cmiOHXvY7xX6HdykyD6qojdBV/UFLpoHKDv3NoA3CtQjojF
 PkFxmyIoo3r9g==
Date: Sun, 20 Dec 2026 20:07:37 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Subject: Re: [PATCH v2 5/5] tests/functional: Add a test for the PCIe
 Endpoint devices
Message-ID: <ayfn4OatXTAS04_i@debian>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
 <20261204-pcie-ep-emulation-v2-5-ce3b3a393e7f@kernel.org>
 <7e51a5ea-c18c-49d1-98a9-d2fe6fe891eb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7e51a5ea-c18c-49d1-98a9-d2fe6fe891eb@oss.qualcomm.com>
Received-SPF: pass client-ip=172.105.4.254; envelope-from=mani@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:57:23PM -0800, Pierrick Bouvier wrote:
> On 12/4/2026 5:02 AM, Manivannan Sadhasivam wrote:
> > From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> > 
> > Boot a single aarch64 guest that drives both ends of an emulated PCIe
> > link. The Endpoint Controller driver binds to pcie-ep-ctrl, a
> > pci_epf_test Function is built through configfs, and starting the link
> > makes the controller hotplug that Function onto a Root Port of the same
> > machine. The same kernel then enumerates the Function as an ordinary PCI
> > device, binds the pci_endpoint_test host driver to it, and the kernel
> > selftest exercises the BARs and the memcpy data path across the link.
> > 
> > The guest kernel and root filesystem are a hosted artifact, because the
> > Endpoint Controller driver that programs this device is not upstream
> > yet. The script that builds both from pinned sources lives at
> > https://github.com/Mani-Sadhasivam/qemu-ep-stack.
> 
> Should be qemu-ep-artifacts repo.
> 

Ah yes... Will fix.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

