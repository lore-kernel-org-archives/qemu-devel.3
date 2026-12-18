Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E2C606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cgoEhPe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeQgC-00005g-OJ; Fri, 18 Dec 2026 00:38:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xeQgA-00005U-0B
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:38:54 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xeQg7-0001Z3-DJ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:38:53 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so1412490d50.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:38:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797572328; cv=none;
 d=google.com; s=arc-20260327;
 b=C23+0R2yDO+t5+/ZCl+2XZpuXbEVGVM8fXAXeTheEtCX+r9p3j9H4eDvIYeoUeKJ0W
 eSjifH+FcSUBGuiO67XI2woRNVUTDjxDIis9yxMBMrPtKp0o3BXYJLZiSTsOFwPWu2oo
 A1WrDODwKv7Bl003mdUotSHDmRno7hYtRi59POwiFrnzHE1j2VY7Dtw0jNVlwzt8o2QW
 yBpQZcxE9vypiv7T37fw4oAusvjJahG0FtIrBCyY4EC69ogcm0LnP67LQy4081sChgHF
 m49akaolH+Z8g2aNjr6nM7za/gUii6q01dYqzzLiR+P05gQJi3b0+awQtbiInu28Po7b
 Z06Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=TaI5H/a8/OEDeiPpEqS6DvkxVmYGsBO+g0a3+nbX4rU=;
 fh=GQ25sA32DxLrU+7OM3xxnx9mwun82NesPVIcQDymG/o=;
 b=HvXWY13DcHyobmxxz18a1GmWvkWV8L71oYmiVZpF43nPAjxF3/I1GGirKOCDepgT3g
 kqJCj8SBElh3+KRp5TVGUCUnL5Viof0Md4zdfIdg/AmSfQPs6MgaoL9OB79X1KeNtjAr
 P0GdaKc6vnYZDDHJgplYuPjz30i0Yz7eIoe/zmOmOL69IQIiCx3p9WygB0RKjWBXueFp
 FjBHedeVMw00UeYtFCsXMmt4OpniPiwQ1UrPSt3shcAduVvoruNcDPj3bfihoMafu5cB
 qSSUneGgdiIHoMKtyvry4OU+pqWVx+gjF1mgZ3mrQAFI7rDnZzLCgxtBmo6dREbRw9hs
 qwvw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797572328; x=1798177128; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TaI5H/a8/OEDeiPpEqS6DvkxVmYGsBO+g0a3+nbX4rU=;
 b=0cgoEhPe/ozJZpvplk1i63mfL0X7rIaHTGEbPg/cLjkYjpOx6oPfSmiHeXrngERWV5
 W3RphGx654B/EQHNAKrIEEKO3L7uNFVRnLUkBfD2UAX7BlGiqE0Q4ExawAjVXdIBTQQ6
 MCIq+VIEFn7X2Wf4VVIvpK/5Dk/CM8XHIcFa2+fnh9db5NrPFQsLl2XivIyxcrnHvQBc
 bwzcz0AG+fswLrAAAGE5XlRoZ8EOqwAR5xLoubWi6PtBYMQ0rMM2ow4Hmuqygkk1xDkF
 TGtzsjs+O20ubf40/iBsWEtf4vP+XFkUrTQnlUA5Wc4/EjGuoU7avrv7u2Jy+0rUciFs
 GfSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797572328; x=1798177128;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TaI5H/a8/OEDeiPpEqS6DvkxVmYGsBO+g0a3+nbX4rU=;
 b=fUVteK+bMJV1VojsbjMR88U09sYDAd9aHf0Qvpi4wnydRAE2KWWFJIoCLazs91DHto
 ZyiRmqgd5iO/BOR6ckOar/DY5DAD1yIGqmDiG7HbMD3FzYvgaGYkCAiScg4nrZ1uKNrD
 ISMQre89+VNqY6p+RNQXBQZqMsZWmlI/FfAIz5BnBdos2nKdUV6bumu4bKnV1VzWbKh/
 mKq0mF0uYqxe7RX7lv+U/q2A3XDKdYGel1JrpwALm1VHdBmRHaCHjVYdXUX+AiRyQGJl
 4h4hxl9gvzojJIdlF8m+zYQpnx7dSQdugsh5fNTIheMoj7/XK+hckTZskYnwSc3HeTLV
 UciQ==
X-Gm-Message-State: AB4q+uGWBhYpgdwak+G8nDc50eu0mcqbm3gQKvW4bRrebjfau+kicclj
 h68rsgCKuOJ+esT3MyYheRhVGwPHfoIHE6Peg2yfOY6nLrBg41mbLPqMRUXeIpA7Mmo31mYGziI
 gBLQblM1jg+JUFYjjcezhqTjB1emAoM6/yRTQ/Zw=
X-Gm-Gg: AZFdTZfr1ZC6NWGAK2LQfMRUq8x1RC6VI5EN/neCGc6HdSq/3futtmHe1yaMMCOcWot
 6oxNnaOu3/5rhF6hNxosONnjnpXj7LzMmu3MKCi5zKg1vial1UobSx/ukUp25peHaFYzHqV9pjD
 vBL1HlqCkKEK38w40DDKjw0/5oQ296/OmZQK7LLFznOpavU4oE7dGwbPaRlW4016GJBt4wJviP2
 JHvA9X065Vzci5AR8jjdFqI+3dn9oQdqU70u7Zt3A/NvJ4jCc64IwFa2brmZubo0YR8mWmG5F4o
 /Or/27uYPhBEi4FIJWX7PxKodJAH85511x33hXaq52vUjg4SueRidNr1Gc4/zGXe+HWxanZ5ztz
 g40wmOgT1hxAyozQOQgn2XNIlUYWukpausN/j4yKh6CfmSaqdNgdV4jOssOFMAhFvtanUdMY8HY
 prDbvqx/q6qeQMnpcSogGpfzhxFVvX723Lub1DXg4Dtis8S1Jo
X-Received: by 2002:a05:690e:128f:b0:67d:d775:3321 with SMTP id
 956f58d0204a3-680bd5fed6dmr1489403d50.135.1797572328248; Thu, 17 Dec 2026
 21:38:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-fix-e1000-error-reporting-v1-1-5dda2afa4df2@gmail.com>
In-Reply-To: <20261207-fix-e1000-error-reporting-v1-1-5dda2afa4df2@gmail.com>
From: Chaitanya Dhere <dherechaitanya@gmail.com>
Date: Fri, 18 Dec 2026 11:08:39 +0530
X-Gm-Features: Aa3M54o_YlpbW2EUFp1O4RPGWiy3NvQqXSdBhL6SolSrPgr5dB93Hc2m1uDf54o
Message-ID: <CAG=op9eEP5y86rZbvTwKif0GMSJ=oWXC=Tz7K1QjCkUo_8oqjQ@mail.gmail.com>
Subject: Re: [PATCH] hw/net/e1000e: Enable PCIe AER reporting in DevCtl
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Content-Type: multipart/alternative; boundary="0000000000001559d90662e1ec2e"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=dherechaitanya@gmail.com; helo=mail-yx1-xb12d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001559d90662e1ec2e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Gentle ping/reminder on reviewing this. This fixes QEMU issue #4574. It
enables the PCIe AER reporting bits for e100e and includes a qtest for
Device Control readback. Could someone please help in the review ?
I will be happy to address the feedback if any.

Thanks,
Chaitanya Dhere

On Mon, Dec 7, 2026 at 11:01=E2=80=AFAM Chaitanya Dhere <dherechaitanya@gma=
il.com>
wrote:

> e1000e code initializes PCIe capability along with
> AER but does not call pcie_cap_deverr_init() to initialize
> the same. This masks out error reporting bits like CERE,
> FERE, URRE, etc. Therefore, when guest OS attempts to
> enable or perform error reporting, the errors are
> prevented from reaching the root port.
>
> Call pcie_cap_deverr_init() so guest writes to PCI_EXP_DEVCTL
> take effect and reported errors reach the Root Port.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4574
>
> Add a qtest to verify the error reporting bits can be written
> to and read back as expected on the emulated e1000e PCIe device.
>
> Signed-off-by: Chaitanya Dhere <dherechaitanya@gmail.com>
> ---
>  hw/net/e1000e.c           |  1 +
>  tests/qtest/e1000e-test.c | 22 ++++++++++++++++++++++
>  2 files changed, 23 insertions(+)
>
> diff --git a/hw/net/e1000e.c b/hw/net/e1000e.c
> index 96737ddb51..6a05a30f99 100644
> --- a/hw/net/e1000e.c
> +++ b/hw/net/e1000e.c
> @@ -480,6 +480,7 @@ static void e1000e_pci_realize(PCIDevice *pci_dev,
> Error **errp)
>          hw_error("Failed to initialize AER capability");
>      }
>
> +    pcie_cap_deverr_init(pci_dev);
>      pcie_dev_ser_num_init(pci_dev, e1000e_dsn_offset,
>                            e1000e_gen_dsn(macaddr));
>
> diff --git a/tests/qtest/e1000e-test.c b/tests/qtest/e1000e-test.c
> index 8300bf5a5b..c2e3d36fc6 100644
> --- a/tests/qtest/e1000e-test.c
> +++ b/tests/qtest/e1000e-test.c
> @@ -25,6 +25,7 @@
>
>
>  #include "qemu/osdep.h"
> +#include "standard-headers/linux/pci_regs.h"
>  #include "libqtest-single.h"
>  #include "libqos/pci-pc.h"
>  #include "net/eth.h"
> @@ -181,6 +182,26 @@ static void test_e1000e_hotplug(void *obj, void
> *data, QGuestAllocator * alloc)
>      qpci_unplug_acpi_device_test(qts, "e1000e_net", 0x06);
>  }
>
> +static void test_e1000e_aer(void *obj, void *data, QGuestAllocator *allo=
c)
> +{
> +    QE1000E_PCI *e1000e =3D obj;
> +    QPCIDevice *dev =3D &e1000e->pci_dev;
> +    uint8_t cap;
> +    uint8_t devctl, error_mask;
> +
> +    cap =3D qpci_find_capability(dev, PCI_CAP_ID_EXP, 0);
> +    g_assert_cmpuint(cap, !=3D, 0);
> +
> +    error_mask =3D PCI_EXP_DEVCTL_CERE | PCI_EXP_DEVCTL_NFERE |
> +           PCI_EXP_DEVCTL_FERE | PCI_EXP_DEVCTL_URRE;
> +
> +    devctl =3D qpci_config_readw(dev, cap + PCI_EXP_DEVCTL);
> +    qpci_config_writew(dev, cap + PCI_EXP_DEVCTL, devctl | error_mask);
> +    g_assert_cmphex(qpci_config_readw(dev, cap + PCI_EXP_DEVCTL) &
> error_mask,
> +                        =3D=3D, error_mask);
> +
> +}
> +
>  static void data_test_clear(void *sockets)
>  {
>      int *test_sockets =3D sockets;
> @@ -216,6 +237,7 @@ static void register_e1000e_test(void)
>      qos_add_test("multiple_transfers", "e1000e",
>                        test_e1000e_multiple_transfers, &opts);
>      qos_add_test("hotplug", "e1000e", test_e1000e_hotplug, &opts);
> +    qos_add_test("aer", "e1000e", test_e1000e_aer, &opts);
>  }
>
>  libqos_init(register_e1000e_test);
>
> ---
> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> change-id: 20261207-fix-e1000-error-reporting-05895ffc8e8a
>
> Best regards,
> --
> Chaitanya Dhere <dherechaitanya@gmail.com>
>
>

--0000000000001559d90662e1ec2e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div>Hi,=C2=A0<br><br></div>Gentle ping/reminder on r=
eviewing this. This fixes QEMU issue #4574.=C2=A0<span>It enables the PCIe =
AER reporting bits for e100e</span><span>=C2=A0and includes a qtest for Dev=
ice Control readback. Could someone please help in the review ?<br></span><=
/div><div><span>I will be happy to address the feedback if any.</span></div=
><div><span><br></span></div><div><span>Thanks,</span></div><div><span>Chai=
tanya Dhere</span></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 7, 2026 at 11:01=
=E2=80=AFAM Chaitanya Dhere &lt;<a href=3D"mailto:dherechaitanya@gmail.com"=
>dherechaitanya@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,20=
4,204);padding-left:1ex">e1000e code initializes PCIe capability along with=
<br>
AER but does not call pcie_cap_deverr_init() to initialize<br>
the same. This masks out error reporting bits like CERE,<br>
FERE, URRE, etc. Therefore, when guest OS attempts to<br>
enable or perform error reporting, the errors are<br>
prevented from reaching the root port.<br>
<br>
Call pcie_cap_deverr_init() so guest writes to PCI_EXP_DEVCTL<br>
take effect and reported errors reach the Root Port.<br>
<br>
Resolves: <a href=3D"https://gitlab.com/qemu-project/qemu/-/issues/4574" re=
l=3D"noreferrer" target=3D"_blank">https://gitlab.com/qemu-project/qemu/-/i=
ssues/4574</a><br>
<br>
Add a qtest to verify the error reporting bits can be written<br>
to and read back as expected on the emulated e1000e PCIe device.<br>
<br>
Signed-off-by: Chaitanya Dhere &lt;<a href=3D"mailto:dherechaitanya@gmail.c=
om" target=3D"_blank">dherechaitanya@gmail.com</a>&gt;<br>
---<br>
=C2=A0hw/net/e1000e.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<b=
r>
=C2=A0tests/qtest/e1000e-test.c | 22 ++++++++++++++++++++++<br>
=C2=A02 files changed, 23 insertions(+)<br>
<br>
diff --git a/hw/net/e1000e.c b/hw/net/e1000e.c<br>
index 96737ddb51..6a05a30f99 100644<br>
--- a/hw/net/e1000e.c<br>
+++ b/hw/net/e1000e.c<br>
@@ -480,6 +480,7 @@ static void e1000e_pci_realize(PCIDevice *pci_dev, Erro=
r **errp)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0hw_error(&quot;Failed to initialize AER c=
apability&quot;);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 =C2=A0 pcie_cap_deverr_init(pci_dev);<br>
=C2=A0 =C2=A0 =C2=A0pcie_dev_ser_num_init(pci_dev, e1000e_dsn_offset,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0e1000e_gen_dsn(macaddr));<br>
<br>
diff --git a/tests/qtest/e1000e-test.c b/tests/qtest/e1000e-test.c<br>
index 8300bf5a5b..c2e3d36fc6 100644<br>
--- a/tests/qtest/e1000e-test.c<br>
+++ b/tests/qtest/e1000e-test.c<br>
@@ -25,6 +25,7 @@<br>
<br>
<br>
=C2=A0#include &quot;qemu/osdep.h&quot;<br>
+#include &quot;standard-headers/linux/pci_regs.h&quot;<br>
=C2=A0#include &quot;libqtest-single.h&quot;<br>
=C2=A0#include &quot;libqos/pci-pc.h&quot;<br>
=C2=A0#include &quot;net/eth.h&quot;<br>
@@ -181,6 +182,26 @@ static void test_e1000e_hotplug(void *obj, void *data,=
 QGuestAllocator * alloc)<br>
=C2=A0 =C2=A0 =C2=A0qpci_unplug_acpi_device_test(qts, &quot;e1000e_net&quot=
;, 0x06);<br>
=C2=A0}<br>
<br>
+static void test_e1000e_aer(void *obj, void *data, QGuestAllocator *alloc)=
<br>
+{<br>
+=C2=A0 =C2=A0 QE1000E_PCI *e1000e =3D obj;<br>
+=C2=A0 =C2=A0 QPCIDevice *dev =3D &amp;e1000e-&gt;pci_dev;<br>
+=C2=A0 =C2=A0 uint8_t cap;<br>
+=C2=A0 =C2=A0 uint8_t devctl, error_mask;<br>
+<br>
+=C2=A0 =C2=A0 cap =3D qpci_find_capability(dev, PCI_CAP_ID_EXP, 0);<br>
+=C2=A0 =C2=A0 g_assert_cmpuint(cap, !=3D, 0);<br>
+<br>
+=C2=A0 =C2=A0 error_mask =3D PCI_EXP_DEVCTL_CERE | PCI_EXP_DEVCTL_NFERE |<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0PCI_EXP_DEVCTL_FERE | PCI_EXP_DEV=
CTL_URRE;<br>
+<br>
+=C2=A0 =C2=A0 devctl =3D qpci_config_readw(dev, cap + PCI_EXP_DEVCTL);<br>
+=C2=A0 =C2=A0 qpci_config_writew(dev, cap + PCI_EXP_DEVCTL, devctl | error=
_mask);<br>
+=C2=A0 =C2=A0 g_assert_cmphex(qpci_config_readw(dev, cap + PCI_EXP_DEVCTL)=
 &amp; error_mask,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =3D=3D, error_mask);<br>
+<br>
+}<br>
+<br>
=C2=A0static void data_test_clear(void *sockets)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0int *test_sockets =3D sockets;<br>
@@ -216,6 +237,7 @@ static void register_e1000e_test(void)<br>
=C2=A0 =C2=A0 =C2=A0qos_add_test(&quot;multiple_transfers&quot;, &quot;e100=
0e&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0test_e1000e_multiple_transfers, &amp;opts);<br>
=C2=A0 =C2=A0 =C2=A0qos_add_test(&quot;hotplug&quot;, &quot;e1000e&quot;, t=
est_e1000e_hotplug, &amp;opts);<br>
+=C2=A0 =C2=A0 qos_add_test(&quot;aer&quot;, &quot;e1000e&quot;, test_e1000=
e_aer, &amp;opts);<br>
=C2=A0}<br>
<br>
=C2=A0libqos_init(register_e1000e_test);<br>
<br>
---<br>
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011<br>
change-id: 20261207-fix-e1000-error-reporting-05895ffc8e8a<br>
<br>
Best regards,<br>
--=C2=A0 <br>
Chaitanya Dhere &lt;<a href=3D"mailto:dherechaitanya@gmail.com" target=3D"_=
blank">dherechaitanya@gmail.com</a>&gt;<br>
<br>
</blockquote></div>

--0000000000001559d90662e1ec2e--

