Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D374606A325
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 16:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WtXOjNwH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=icCgpE2R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QjPVcX+5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Gi9ipAqa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xexF4c6Ajtv+m+kUKyhfD93mVMn8lDmTbGXE8eOkYMc=; b=WtXOjNwHgbIHHvy8zgP7/mAyBQ
	mvhJRX9K6+SDEmwxKbxVIBBsQ0vkiR4mfFBrBvF2ejYhNlAw+ruwbU84kaUC4bH58Z8IUYnIJOWe4
	p9Y8G0hW3OpRVChOddejtoY8nuuvpfYh/ptHgxVCGKvupU0U72sBFDvLO+wY0zD4p0LM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiCN-000000005cn-3yPW;
	Sun, 29 Nov 2026 16:56:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXiCM-000000005ch-0Two
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:56:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6qyA2Yyg3OEo3i+NPOAVzZ84hoJfJfvf2O2DUMyCRqc=; b=icCgpE2R7OAwrotuRbS1GJg9Lw
 YAS9cwSsHDbv96Ey+FGm/VvCLWNzDGM7744IpKZhd/mY5Qu861rA+UfTmycv+GUWF5grO5zVVryqH
 HOW6dPMmT/SOun0OMYkceFpnmLxldKjmo0ExfkjYGlgQDFjN+pfUTtzZecAWaHzBM4Zk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6qyA2Yyg3OEo3i+NPOAVzZ84hoJfJfvf2O2DUMyCRqc=; b=QjPVcX+5sZ1wyn34xPZsykBaSp
 wJRbPIOIvXYlUMUP03Z3yvX5r9Amnr5HcxDjg3ctVPC9WI3Au3lamiZXd8a1vXFrPbWMZBhEwkSZN
 R9o72aOuSppziVLorDVeUIAu06vmpKARin167v1fZaW8nkYJuAZLWmNuK/tF+LuoBlM4=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXiCL-000000003e8-1p3C for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:56:22 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso7446254f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 08:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795971375; x=1796576175; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6qyA2Yyg3OEo3i+NPOAVzZ84hoJfJfvf2O2DUMyCRqc=;
 b=Gi9ipAqaKYIUhnKVYgq/nkbA1mFW8aVJIsjzpC9MlLFFvtSrMRSnnkpNwjekauWoIq
 GgIIX5M0pyaSHWpemkKmoFPHO9RM6IQCqmYhXcpGGFo35wN7lFpJ39EnIAon5prxMSjR
 JI3Km/vdemWDvYUatncH8woLmXugnSb+OtsqJV7x5ObKKoE8NNAij83y0vq/i4Hn6A5+
 M3vVPulETWU3MFTDJXRBYpvp+7JXp7c7+JWj6zpiVN8Ah6vrX9aWYoH2gvQK2lZjEqdj
 FHojnZfCK6Fkd/Ie7oKmvv/hJehFpf5wrfvHuPrvli3m40iI2nlkrz3a4d7biZszdYtX
 J2rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795971375; x=1796576175;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6qyA2Yyg3OEo3i+NPOAVzZ84hoJfJfvf2O2DUMyCRqc=;
 b=dbC3dwTvu66rnHuo/ucz+65oHvFsPtA4GcJTqk/j43E/uv+uzIWUnaLr5KHoaKCYck
 Gj7k1+e4trM5y3NYbhPzPH/S2Bagf/PRLwKfAKFO9/0uxthiVmQAgc5tKRmJS5g6gr9s
 Q8qxDrQS0KBwkSYUeUYtu8QqXlgPdW2dJY8Tw1psSh0JN2jqTH620ku7id7iwzbkDItU
 y4BtKzGH21rg1rMIFfk7kTG/QrvxhbDeXlyDptuOFUySSGHsnXb5WjMNNm4VePQ9upRu
 3+WkHHGR9aFZwyQCBFitFnooZewh8cxT9ajApsWJZgbO4wBFEgokhRY1AZRMC3pKq2ln
 4cxg==
X-Gm-Message-State: APuU4Z9Z1WUvA98V/oc5M0K19IZyrgsayxzUQzihsvJNFalkSa1sSEdU
 TrgXRbnOLJogOqMyHgYBhbQex1mteK1VTPJxqMrDnwITSCSOn61m3cULrLrKigRh81Vd5zikTfY
 8MyGSef/VD/o5h9KP3gp9UjGCGgwkPJUQxsD3YoITK69PkhCFazqJR3cCzf3vyGx7agAC
X-Gm-Gg: AZFdTZfO/fHRcj6N67lqb9DrwveGurzP7+KKUy61rQr0/QhRMw+nQRxmyyAy61Khfa4
 jS6tUnL8ZCrkVmno83YBHld0u7laqgWi1kVS25QaSeb2/Fq5MtBKhXDcJtte7ihSMGRPoCO76ZR
 3e9DX5/55SAHXuUIxq3LTx2JWn+x9ukM3o3+jSXUxQWjpJVkmArlI3vfvOIkJpfjVNQFlNMs/m9
 WP8ha0xLtXMZjiQeoVIrsFXbj9o0U05SVrL1E7iWOv9k2QpaJRb9Ifojc4zuPkD1GBMSfFYR8D2
 oyGsQRbro1Eg6D7sbZ8A+sxp15tlPVMU9o5iAxoRGJ3ovZuDORwf95Gk7NA7pjYJ0EbbX5JTKZT
 QB9ddeLQK3EHS+nklOozhb5Nmm8nG2oY21GSiZ7AR10GkV25Fc8OvsNl3+Q2egOqhyldMsu9DIQ
 NBheO1WnIBdwAYPfNwK+yWKQHBn/nnJLbf9BT+1PYqbch11sAIiIRK/jcEdczn/si7M0mwkX9tO
 kUr0W8ugxVuEv33t8J6jt//wEg9pQafuFEJhcERnURg7Vbe1rv1Hr7JALAoeOhVo0x2bsC7Ef1+
 RDURyL4RJhDPv64TA9hTD0bFqA42vVjSV6UlGWn+bMH1wv459Uqh/eI3Nb6yw5Aucgv7uWoypFT
 bMWBhBoX+3+NiS6HFVFZ/n0G9N2s6Vjnuc+C/c7fZN07tLEQ4D0gHpd8p1UvwL+eHloaqBWH4cq
 72IC/fIn/tpp5zNoQ=
X-Received: by 2002:a05:6000:4617:b0:48b:9d2:1a6a with SMTP id
 ffacd0b85a97d-4abab5ea335mr61275042f8f.1.1795971374638; 
 Sun, 29 Nov 2026 08:56:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d60sm60576936f8f.3.2026.11.29.08.56.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 08:56:14 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 16:56:13 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ib7c79652a694313fa398852353bd1719f6ce7634
X-Gerrit-Change-Number: 2361
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2361?usp=email>
X-Gerrit-Commit: 189fc28e7c86cc4620746b1e95bad5119fb3cb55
In-Reply-To: <gerrit.1795790419000.Ib7c79652a694313fa398852353bd1719f6ce7634@gerrit.openvpn.net>
References: <gerrit.1795790419000.Ib7c79652a694313fa398852353bd1719f6ce7634@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1NzkwNDE5MDAwLkliN2M3OTY1MmE2OTQzMTNmYTM5ODg1MjM1M2JkMTcxOWY2Y2U3NjM0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ec74be74ba2857fd1472d9086255687edd62afa0-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXiCL-000000003e8-1p3C
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpnmsica: don't
 reuse the freed adapter address list
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6437402004997511192=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6437402004997511192==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ab6L3sO5j4I="; charset=UTF-8

--ab6L3sO5j4I=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2361?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: openvpnmsica: don't =
reuse the freed adapter address list
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

openvpnmsica: don't reuse the freed adapter addre=
ss list

If GetAdaptersAddresses() overflowed on both attempts, find_adapte=
rs()
freed the buffer, then walked and freed it again=2E Fail instead=2E

C=
hange-Id: Ib7c79652a694313fa398852353bd1719f6ce7634
Signed-off-by: Razvan C=
ojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenheld <frank@lichtenh=
eld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2361
Mess=
age-Id: <20261127181255=2E25132-1-gert@greenie=2Emuc=2Ede>
URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42095=2Eht=
ml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpnm=
sica/openvpnmsica=2Ec
1 file changed, 7 insertions(+), 0 deletions(-)


  g=
it pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/61/2361/2

=
diff --git a/src/openvpnmsica/openvpnmsica=2Ec b/src/openvpnmsica/openvpnms=
ica=2Ec
index d2fd9af=2E=2E0ae8992 100644
--- a/src/openvpnmsica/openvpnmsi=
ca=2Ec
+++ b/src/openvpnmsica/openvpnmsica=2Ec
@@ -183,6 +183,7 @@
        =
 }
 
         free(pAdapterAdresses);
+        pAdapterAdresses =3D NULL;
 =
        if (ulResult !=3D ERROR_BUFFER_OVERFLOW)
         {
             /*=
 MSDN does not mention GetAdaptersAddresses() to set GetLastError()=2E
@@ -=
193,6 +194,12 @@
             goto cleanup_pAdapterList;
         }
     }
=
+    if (pAdapterAdresses =3D=3D NULL)
+    {
+        msg(M_NONFATAL, "%s:=
 GetAdaptersAddresses() kept overflowing", __FUNCTION__);
+        uiResult=
 =3D ERROR_BUFFER_OVERFLOW;
+        goto cleanup_pAdapterList;
+    }
 
  =
   /* Count adapters=2E */
     size_t adapter_count =3D 0;

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2361?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib7c79652a694313fa398852353bd1=
719f6ce7634
Gerrit-Change-Number: 2361
Gerrit-PatchSet: 2
Gerrit-Owner: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--ab6L3sO5j4I=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2361?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">openvpnmsica: don&#39;t reuse the freed adapter address list<br><br>If =
GetAdaptersAddresses() overflowed on both attempts, find_adapters()<br>free=
d the buffer, then walked and freed it again=2E Fail instead=2E<br><br>Chan=
ge-Id: Ib7c79652a694313fa398852353bd1719f6ce7634<br>Signed-off-by: Razvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2361<br>Message-Id: &lt;20261127181255=2E25132-1-gert@greenie=2Emu=
c=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Es=
ourceforge=2Enet/msg42095=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@gr=
eenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpnmsica/openvpnmsica=2Ec<br>1 fil=
e changed, 7 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/61/2361/2</pre>=
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><sp=
an>diff --git a/src/openvpnmsica/openvpnmsica=2Ec b/src/openvpnmsica/openvp=
nmsica=2Ec</span><br><span>index d2fd9af=2E=2E0ae8992 100644</span><br><spa=
n>--- a/src/openvpnmsica/openvpnmsica=2Ec</span><br><span>+++ b/src/openvpn=
msica/openvpnmsica=2Ec</span><br><span>@@ -183,6 +183,7 @@</span><br><span>=
         }</span><br><span> </span><br><span>         free(pAdapterAdresses=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        pAdapterA=
dresses =3D NULL;</span><br><span>         if (ulResult !=3D ERROR_BUFFER_O=
VERFLOW)</span><br><span>         {</span><br><span>             /* MSDN do=
es not mention GetAdaptersAddresses() to set GetLastError()=2E</span><br><s=
pan>@@ -193,6 +194,12 @@</span><br><span>             goto cleanup_pAdapter=
List;</span><br><span>         }</span><br><span>     }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (pAdapterAdresses =3D=3D NULL)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        msg(M_NONFATAL, &quot;%s: G=
etAdaptersAddresses() kept overflowing&quot;, __FUNCTION__);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        uiResult =3D ERROR_BUFFER_=
OVERFLOW;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        go=
to cleanup_pAdapterList;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    }</span><br><span> </span><br><span>     /* Count adapters=2E */</=
span><br><span>     size_t adapter_count =3D 0;</span><br></pre><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2361?usp=3Dema=
il">change 2361</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2361?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>=

<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"=
display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ge=
rrit-Change-Id: Ib7c79652a694313fa398852353bd1719f6ce7634 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2361 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</=
body></html>
--ab6L3sO5j4I=--


--===============6437402004997511192==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6437402004997511192==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6437402004997511192==--

